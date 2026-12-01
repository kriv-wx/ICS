/* ============================================================================
 * 计算机系统基础 实验二  任务2
 * 用汇编语言编写“计算平均成绩”函数，代替任务1 中用 C 语言编写的函数，
 * 其他程序保持不变；测试该汇编函数的运行速度。
 *
 *   环境：Linux x86-64，System V 64 位调用约定
 *         第 1 个参数 s 在 RDI，第 2 个参数 n 在 ESI，返回值在 EAX
 *   struct student 布局：
 *         name[8](偏移0)  sid[11](偏移8)  scores[8](偏移20)  average(偏移36)
 *         sizeof = 38
 *
 * 这个汇编版本是“未优化”的逐句翻译：i、j、sum 都放在栈上的内存变量里，
 * 每取一个分数都重新计算 s[i] 的地址，除以 8 使用慢速的 idiv 指令。
 *
 * 编译：
 *   gcc -O0 -g -fno-pie -no-pie -o task2_debug task2.c task2.s
 *   gcc -O2    -fno-pie -no-pie -o task2       task2.c task2.s
 * ==========================================================================*/
#include <stdio.h>
#include <string.h>
#include <sys/time.h>

#define N            12
#define COURSE_NUM   8
#define REPEAT_AVG   200000
#define REPEAT_SORT  100000

struct student {
    char  name[8];
    char  sid[11];
    short scores[COURSE_NUM];
    short average;
};

/* 任务1 的 C 版：保留一份用于正确性校验和速度对照（程序其余逻辑不变） */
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

/* 任务2：汇编版“计算平均成绩”，定义在独立的 task2.s 中 */
extern void computeAverageScore(struct student* s, int n);

/* 汇编函数在 task2.s 中定义，与本 C 文件分别汇编/编译后链接。 */

/* 排序函数保持任务1 的 C 冒泡排序不变 */
void sortByAverage(struct student* s, int n){
    int i, j;
    struct student t;
    for(i = 0; i < n - 1; i++){
        for(j = 0; j < n - 1 - i; j++){
            if(s[j].average < s[j + 1].average){
                t = s[j];
                s[j] = s[j + 1];
                s[j + 1] = t;
            }
        }
    }
}

/* ---------------- 通用小工具 ---------------- */

static struct student g_data[N];
static struct student g_origin[N];
static struct student g_work[N];
static struct student g_ref[N];
static volatile short g_sink;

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

/* 汇编版结果与 C 版逐个学生比对 */
static int check_asm_average(const struct student* ref, int n){
    int i, bad = 0;
    memcpy(g_work, g_origin, sizeof(g_origin));
    computeAverageScore(g_work, n);
    for(i = 0; i < n; i++)
        if(g_work[i].average != ref[i].average) bad++;
    return bad;
}

/* ---------------- 计时 ---------------- */

typedef void (*avg_fn_t)(struct student*, int);

static double time_average_us(avg_fn_t f, int n, int repeat){
    long long t0, t1;
    int r;
    f(g_work, n);                                   /* 预热 */
    t0 = current_micros();
    for(r = 0; r < repeat; r++){
        f(g_work, n);
        g_sink ^= g_work[r % n].average;
    }
    t1 = current_micros();
    return (double)(t1 - t0);
}

static double time_sort_us(int n, int repeat){
    long long t0, t1, t_both, t_copy;
    int r;
    memcpy(g_work, g_origin, sizeof(g_origin));
    sortByAverage(g_work, n);
    t0 = current_micros();
    for(r = 0; r < repeat; r++){
        memcpy(g_work, g_origin, sizeof(g_origin));
        sortByAverage(g_work, n);
        g_sink ^= g_work[0].average;
    }
    t1 = current_micros();
    t_both = t1 - t0;
    t0 = current_micros();
    for(r = 0; r < repeat; r++){
        memcpy(g_work, g_origin, sizeof(g_origin));
        g_sink ^= g_work[0].average;
    }
    t1 = current_micros();
    t_copy = t1 - t0;
    return (double)(t_both - t_copy);
}

int main(void){
    double t_asm, t_c, t_sort;
    int bad, i;

    init_students(g_data, N);
    memcpy(g_origin, g_data, sizeof(g_data));

    /* 先用 C 版算出“标准答案” */
    memcpy(g_ref, g_data, sizeof(g_data));
    computeAverageScore_c(g_ref, N);

    /* 正式数据用汇编版求平均（任务2：只用汇编函数替换 C 函数） */
    computeAverageScore(g_data, N);

    printf("========== 实验二 任务2：汇编版“计算平均成绩” ==========\n");
    printf("学生人数 N = %d，课程门数 = %d\n", N, COURSE_NUM);

    printf("\n---------- (1) 正确性校验：汇编版 vs 任务1 的 C 版 ----------\n");
    bad = check_asm_average(g_ref, N);
    if(bad == 0) printf("[一致] 汇编版算出的 %d 个平均分与 C 版完全相同\n", N);
    else         printf("[不一致] 有 %d 个学生的平均分不同\n", bad);

    printf("\n---------- (2) 排序前的学生信息（平均分由汇编函数计算）----------\n");
    print_table_header();
    for(i = 0; i < N; i++) print_student(&g_data[i]);

    /* 计时：汇编版求平均、C 版求平均（对照）、冒泡排序 */
    memcpy(g_work, g_origin, sizeof(g_origin));
    t_asm  = time_average_us(computeAverageScore,   N, REPEAT_AVG);
    t_c    = time_average_us(computeAverageScore_c, N, REPEAT_AVG);
    t_sort = time_sort_us(N, REPEAT_SORT);

    sortByAverage(g_data, N);
    printf("\n---------- (3) 排序后的学生信息（排序函数仍为任务1 的 C 冒泡排序）----------\n");
    print_table_header();
    for(i = 0; i < N; i++) print_student(&g_data[i]);

    printf("\n---------- (4) 函数运行时间 ----------\n");
    printf("汇编版 computeAverageScore：重复 %d 次，总耗时 %8.0f us，平均每次 %8.2f ns\n",
           REPEAT_AVG, t_asm, t_asm * 1000.0 / REPEAT_AVG);
    printf("C 版  computeAverageScore：重复 %d 次，总耗时 %8.0f us，平均每次 %8.2f ns\n",
           REPEAT_AVG, t_c, t_c * 1000.0 / REPEAT_AVG);
    printf("C 版  sortByAverage      ：重复 %d 次，总耗时 %8.0f us，平均每次 %8.2f ns\n",
           REPEAT_SORT, t_sort, t_sort * 1000.0 / REPEAT_SORT);

    printf("\n---------- (5) 结果说明 ----------\n");
    printf("本任务只把“计算平均成绩”换成汇编函数，初始化、显示、排序等其余程序与任务1\n");
    printf("完全相同。这个汇编版本是对任务1 C 代码的逐句翻译，变量放在栈上、除以 8 用\n");
    printf("idiv，属于“未优化”的写法；它与 -O0 的 C 版速度接近，通常明显慢于 -O2 的\n");
    printf("C 版（编译器会自动做寄存器分配和向量化）。任务3 将手工对它做寄存器绑定、\n");
    printf("循环展开和 SSE 向量指令优化。\n");

    return 0;
}
