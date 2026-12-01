/* ============================================================================
 * 计算机系统基础 实验二  任务3
 * 对任务2 中用汇编语言编写的“计算平均成绩”函数进行优化。
 *
 * 分模块组织：本 .c 文件通过 extern 调用 task3.s 中的汇编函数。
 * C 文件与汇编文件分别编译/汇编后链接；-O 级别不改写手写汇编指令。
 *
 * 环境：Linux x86-64，System V 64 位调用约定（RDI = s，ESI = n）
 * struct student：scores 偏移 20，average 偏移 36，记录长 38 字节，
 * 记录首址不一定 16 字节对齐，所以 SSE 版用非对齐的 movdqu。
 *
 * 参与对比的 5 个版本：
 *   1. C 版（任务1，比较基准）
 *   2.汇编未优化版（任务2 的逐句翻译：变量在栈上、idiv 除以 8）
 *   3.汇编优化1：寄存器与变量绑定（+ 指针推进 + sar 代 idiv）
 *   4.汇编优化2：循环展开（内层 8 门课全展开，外层一次处理 2 人）
 *   5.汇编优化3：SSE 向量指令（SIMD，一条指令处理多个分数）
 *
 * 编译：
 *   gcc -O0 -g -fno-pie -no-pie -o task3_debug task3.c task3.s
 *   gcc -O2    -fno-pie -no-pie -o task3       task3.c task3.s
 * ==========================================================================*/
#include <stdio.h>
#include <string.h>
#include <sys/time.h>

#define N            64        /* 计时/校验用的学生人数 */
#define SHOW_NUM     8         /* 屏幕上只显示前 8 个学生，避免输出太长 */
#define COURSE_NUM   8
#define REPEAT       100000    /* 每个版本重复调用次数 */
#define ROUNDS       3         /* 测 3 轮取最快的一轮 */

struct student {
    char  name[8];
    char  sid[11];
    short scores[COURSE_NUM];
    short average;
};

/* C 版基准（任务1 的基础写法） */
void computeAverageScore_c(struct student* s, int n){
    int i, j;
    for(i = 0; i < n; i++){
        int sum = 0;
        for(j = 0; j < COURSE_NUM; j++){
            sum += s[i].scores[j];
        }
        s[i].average = (short)(sum / COURSE_NUM);
    }
}

/*  四个汇编函数：定义在独立的 task3.s 中 */
extern void computeAverageScore_asm(struct student* s, int n);        /* 未优化（任务2） */
extern void computeAverageScore_asm_reg(struct student* s, int n);    /* 优化1 */
extern void computeAverageScore_asm_unroll(struct student* s, int n); /* 优化2 */
extern void computeAverageScore_asm_sse(struct student* s, int n);    /* 优化3 */

/* 汇编函数在 task3.s 中定义，与本 C 文件分别汇编/编译后链接。 */

/* ---------------- 通用小工具 ---------------- */

static struct student g_data[N];
static struct student g_ref[N];

static long long current_micros(void){
    struct timeval tv;
    gettimeofday(&tv, NULL);
    return (long long)tv.tv_sec * 1000000 + tv.tv_usec;
}

static void padv(const char* s, int width){
    const unsigned char* p = (const unsigned char*)s;
    int w = 0;
    fputs(s, stdout);
    while(*p){
        if(*p < 0x80){ w += 1; p += 1; }
        else if((*p & 0xE0) == 0xC0){ w += 1; p += 2; }
        else if((*p & 0xF0) == 0xE0){ w += 2; p += 3; }
        else { w += 2; p += 4; }
    }
    while(w < width){ putchar(' '); w++; }
}

static void init_students(struct student* s, int n){
    int i, j;
    memset(s, 0, sizeof(struct student) * n);
    snprintf(s[0].name, sizeof(s[0].name), "huangwx");
    snprintf(s[0].sid,  sizeof(s[0].sid),  "U202514828");
    for(j = 0; j < COURSE_NUM; j++)
        s[0].scores[j] = (short)(58 + (j * 37) % 43);
    for(i = 1; i < n; i++){
        snprintf(s[i].name, sizeof(s[i].name), "S%02d", i % 100);
        snprintf(s[i].sid,  sizeof(s[i].sid),  "U202315%02d", i % 100);
        for(j = 0; j < COURSE_NUM; j++)
            s[i].scores[j] = (short)(45 + (i * 37 + j * 53) % 56);
    }
}

static void print_table_header(void){
    int j;
    char b[16];
    padv("姓名", 10);
    padv("学号", 14);
    for(j = 1; j <= COURSE_NUM; j++){
        snprintf(b, sizeof(b), "课%d", j);
        padv(b, 6);
    }
    padv("平均分", 8);
    printf("\n");
}

static void print_student(const struct student* s){
    int j;
    padv(s->name, 10);
    padv(s->sid, 14);
    for(j = 0; j < COURSE_NUM; j++) printf("%-6d", s->scores[j]);
    printf("%-8d\n", s->average);
}

typedef void (*avg_fn_t)(struct student*, int);

/* 校验：在独立副本上运行 f，与 C 版标准答案逐人比对 */
static void check_one(const char* name, avg_fn_t f, const struct student* ref, int n){
    static struct student t[N];
    int i, bad = 0;
    memcpy(t, ref, sizeof(struct student) * n);
    /* ref 里已经有 C 版算出的平均分；为避免“沿用旧值”，先清掉 average 再算 */
    for(i = 0; i < n; i++) t[i].average = 0;
    f(t, n);
    for(i = 0; i < n; i++)
        if(t[i].average != ref[i].average) bad++;
    padv(name, 34);
    if(bad == 0) printf("[一致]  %d/%d 个学生的平均分与 C 版完全相同\n", n, n);
    else         printf("[不一致] 有 %d 个学生的平均分不同\n", bad);
}

/* 重复 repeat 次调用 f，共 ROUNDS 轮取最快一轮，返回总耗时（us） */
static double bench_total_us(avg_fn_t f, int n, int repeat){
    static struct student work[N];
    long long best = -1, t0, t1;
    int k, r;
    for(k = 0; k < ROUNDS; k++){
        memcpy(work, g_data, sizeof(struct student) * n);
        t0 = current_micros();
        for(r = 0; r < repeat; r++) f(work, n);
        t1 = current_micros();
        if(best < 0 || t1 - t0 < best) best = t1 - t0;
    }
    return (double)best;
}

static void time_row(const char* name, double total_us, double base_asm_us,
                     double base_c_us, int repeat){
    char s1[24], s2[24];
    double per_ns = total_us * 1000.0 / repeat;
    if(base_asm_us > 0) snprintf(s1, sizeof(s1), "%.2fx", base_asm_us / total_us);
    else                snprintf(s1, sizeof(s1), "-");
    if(base_c_us   > 0) snprintf(s2, sizeof(s2), "%.2fx", base_c_us   / total_us);
    else                snprintf(s2, sizeof(s2), "-");
    padv(name, 34);
    printf("%-12.0f %-10.2f %-13s %-13s\n", total_us, per_ns, s1, s2);
}

int main(void){
    int i;
    double t_c, t_asm, t_reg, t_unr, t_sse;

    init_students(g_data, N);
    memcpy(g_ref, g_data, sizeof(g_data));
    computeAverageScore_c(g_ref, N);          /* C 版标准答案 */

    printf("========== 实验二 任务3：汇编版“计算平均成绩”的优化 ==========\n");
    printf("学生人数 N = %d，课程门数 = %d，每个版本重复 %d 次、取 %d 轮最快值\n",
           N, COURSE_NUM, REPEAT, ROUNDS);

    printf("\n---------- (1) 学生信息（只显示前 %d 个，平均分由 C 版计算）----------\n", SHOW_NUM);
    print_table_header();
    for(i = 0; i < SHOW_NUM; i++) print_student(&g_ref[i]);

    printf("\n---------- (2) 正确性校验 ----------\n");
    check_one("C 版（任务1）",                 computeAverageScore_c,          g_ref, N);
    check_one("汇编未优化版（任务2）",         computeAverageScore_asm,        g_ref, N);
    check_one("汇编优化1：寄存器与变量绑定",   computeAverageScore_asm_reg,    g_ref, N);
    check_one("汇编优化2：循环展开",           computeAverageScore_asm_unroll, g_ref, N);
    check_one("汇编优化3：SSE 向量指令",       computeAverageScore_asm_sse,    g_ref, N);

    printf("\n---------- (3) 运行时间对比 ----------\n");
    padv("实现", 34);
    padv("总耗时(us)", 13);
    padv("单次(ns)", 11);
    padv("比任务2", 14);
    padv("比C版", 13);
    putchar('\n');

    t_c   = bench_total_us(computeAverageScore_c,          N, REPEAT);
    t_asm = bench_total_us(computeAverageScore_asm,        N, REPEAT);
    t_reg = bench_total_us(computeAverageScore_asm_reg,    N, REPEAT);
    t_unr = bench_total_us(computeAverageScore_asm_unroll, N, REPEAT);
    t_sse = bench_total_us(computeAverageScore_asm_sse,    N, REPEAT);

    time_row("C 版（任务1）",                 t_c,   t_asm, t_c,   REPEAT);
    time_row("汇编未优化版（任务2）",         t_asm, t_asm, t_c,   REPEAT);
    time_row("汇编优化1：寄存器与变量绑定",   t_reg, t_asm, t_c,   REPEAT);
    time_row("汇编优化2：循环展开",           t_unr, t_asm, t_c,   REPEAT);
    time_row("汇编优化3：SSE 向量指令",       t_sse, t_asm, t_c,   REPEAT);

    printf("\n---------- (4) 优化手段与提速原理分析 ----------\n");
    printf("1) 寄存器与变量绑定\n");
    printf("   未优化版把 i、j、sum 都放在栈上的内存变量里，每取一个分数都要\n");
    printf("   “取下标 -> imul 算地址 -> 取数据”，除以 8 还要几十个时钟周期的 idiv。\n");
    printf("   优化版把记录指针 p、剩余人数、j、sum 全部放进寄存器（r8/r9/r10/r11），\n");
    printf("   用“基址+变址”寻址 20(r10,r11,2) 直接取分数，用 add $38 推进指针，\n");
    printf("   并用一条 sar $3（算术右移）代替 idiv。指令条数和访存次数都大幅减少，\n");
    printf("   这是三版优化中提速最明显的一档。\n");
    printf("2) 循环展开\n");
    printf("   内层 8 门课的循环完全展开成 8 条“取数 + 累加”，省掉 8 次比较和条件\n");
    printf("   跳转（分支预测失败会打断流水线）；外层一次处理 2 个学生，循环控制\n");
    printf("   指令再减半。展开后指令流更连续，取指和分支开销被摊薄。\n");
    printf("3) 使用更快的机器指令：SSE 向量指令（SIMD，数据级并行）\n");
    printf("   8 门课的分数正好是 16 字节，一条 movdqu 全部读入 XMM 寄存器；\n");
    printf("   pmaddwd 一次完成 4 组“相乘再相加”（系数全是 1，等价于相邻两两求和），\n");
    printf("   再用两条 pshufd + paddd 把 4 个部分和横向相加得到总分。\n");
    printf("   相当于把“每门课一次读内存 + 一次加法”压缩成“1 次读内存 + 几条向量\n");
    printf("   指令”，一条指令同时处理多个分数，所以通常是最快的版本。\n");
    printf("4) 与编译器优化（任务1 的 Debug/Release 对比）的关系\n");
    printf("   汇编函数由汇编器逐条翻译，-O0/-O2 对它们几乎没有影响，优化全靠人写；\n");
    printf("   而 C 版在 -O2 下会被 gcc 自动做寄存器分配、循环展开甚至 SSE/AVX\n");
    printf("   自动向量化。所以用 ./task3_debug(-O0) 运行时，C 版明显变慢、\n");
    printf("   手写汇编优化版的优势最大；用 ./task3(-O2) 运行时，C 版会追上\n");
    printf("   甚至接近部分手写汇编版本——这正好印证了任务1 中“Release 为什么快”。\n");

    return 0;
}
