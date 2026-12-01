/* ============================================================================
 * 计算机系统基础 实验二  任务1
 * 用 C 语言编写学生成绩管理程序：
 *   (1) 初始化 N 个学生（第 0 个为本人姓名、学号，其余按规则生成）；
 *   (2) 对“计算平均成绩”“按平均成绩从高到低排序”两个函数分别计时；
 *   (3) 显示排序前、排序后的学生信息，一个学生一行；
 *   (4) 打印 Debug 版 / Release 版的运行效率对比、反汇编代码差异，
 *       并逐条分析 Release 版执行速度提高的原因。
 *
 * （双重循环 + 冒泡排序）
 *
 * 单源文件，直接编译运行：
 *   Debug  版：gcc -O0 -g -fno-pie -no-pie -o task1_debug task1.c
 *   Release版：gcc -O2    -fno-pie -no-pie -o task1       task1.c
 * ==========================================================================*/
#include <stdio.h>
#include <string.h>
#include <sys/time.h>

#define N            12      /* 学生人数（任务书要求 N 自定） */
#define COURSE_NUM   8       /* 8 门课 */
#define REPEAT_AVG   200000  /* 求平均函数重复调用次数，把时间拉长到可测量 */
#define REPEAT_SORT  100000  /* 排序函数重复调用次数 */

/* 与任务书完全一致的结构体定义：
   name[8]  sid[11]  scores[8]  average，sizeof(struct student) = 38 */
struct student {
    char  name[8];
    char  sid[11];
    short scores[COURSE_NUM];
    short average;
};

/* 编译期判断当前可执行文件是 Debug 版还是 Release 版 */
#if defined(__OPTIMIZE__)
  #if defined(__OPTIMIZE_SIZE__)
    #define BUILD_MODE "Release 版（-Os，按代码体积优化）"
  #else
    #define BUILD_MODE "Release 版（-O1/-O2/-O3，已优化）"
  #endif
#else
  #define BUILD_MODE "Debug 版（-O0，未优化）"
#endif

static struct student g_data[N];     /* 正式显示用的数据 */
static struct student g_origin[N];   /* 排序前数据的备份，计时时反复还原 */
static struct student g_work[N];     /* 计时时排序的工作副本 */

/* 防止编译器把重复调用整个优化掉的“数据出口”（见计时函数处的说明） */
static volatile short g_sink;

/* ---------------- 计时与显示小工具 ---------------- */

/* 与说明文档相同的取时间方法（gettimeofday），这里取微秒，分辨率更高 */
static long long current_micros(void){
    struct timeval tv;
    gettimeofday(&tv, NULL);
    return (long long)tv.tv_sec * 1000000 + tv.tv_usec;
}

/* 按显示宽度左对齐输出（中文按 2 列算） */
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

/* ---------------- 数据初始化 ---------------- */

static void init_students(struct student* s, int n){
    int i, j;
    memset(s, 0, sizeof(struct student) * n);

    /* 第 0 个学生：本人姓名、学号 */
    snprintf(s[0].name, sizeof(s[0].name), "huangwx");
    snprintf(s[0].sid,  sizeof(s[0].sid),  "U202514828");
    for(j = 0; j < COURSE_NUM; j++)
        s[0].scores[j] = (short)(58 + (j * 37) % 43);

    /* 其余学生按固定规则生成，每次运行数据相同，便于比较 */
    for(i = 1; i < n; i++){
        snprintf(s[i].name, sizeof(s[i].name), "S%02d", i % 100);
        snprintf(s[i].sid,  sizeof(s[i].sid),  "U202315%02d", i % 100);
        for(j = 0; j < COURSE_NUM; j++)
            s[i].scores[j] = (short)(45 + (i * 37 + j * 53) % 56); /* 45~100 */
    }
}

/* ============ 被测函数1：计算平均成绩============ */
void computeAverageScore(struct student* s, int n){
    int i, j;
    for(i = 0; i < n; i++){
        int sum = 0;
        for(j = 0; j < COURSE_NUM; j++){
            sum += s[i].scores[j];
        }
        s[i].average = (short)(sum / COURSE_NUM);
    }
}

/* ============ 被测函数2：按平均成绩从高到低排序（最基础的冒泡排序）============ */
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

/* ---------------- 显示 ---------------- */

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

/* ---------------- 计时 ---------------- */

/* 求平均不会破坏数据（对同一数据反复算结果一样），可以直接重复调用。
   g_sink 是 volatile 变量：每次调用后把一个平均分“用”一下，
   编译器无法证明后面的调用是多余的，就不会把循环优化成只剩一次。 */
static double time_average_us(int n, int repeat){
    long long t0, t1;
    int r;
    computeAverageScore(g_work, n);                 /* 预热一次 */
    t0 = current_micros();
    for(r = 0; r < repeat; r++){
        computeAverageScore(g_work, n);
        g_sink ^= g_work[r % n].average;
    }
    t1 = current_micros();
    return (double)(t1 - t0);
}

/* 排序会改变数据顺序，所以每轮先还原再排。
   为了不把“还原用的 memcpy”的时间算进排序，采用差值法：
     T_both = memcpy + 排序  的总时间
     T_copy = 只有 memcpy    的总时间
     排序时间 ≈ T_both - T_copy（两边的 memcpy 和 volatile 开销完全相同，相减抵消） */
static double time_sort_us(int n, int repeat){
    long long t0, t1, t_both, t_copy;
    int r;

    memcpy(g_work, g_origin, sizeof(g_origin));
    sortByAverage(g_work, n);                       /* 预热 */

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

/* ---------------- Debug / Release 差异与提速原因（任务要求打印）---------------- */

static void print_debug_release_analysis(void){
    printf("\n---------- (4) Debug 版与 Release 版的反汇编差异及提速原因分析 ----------\n");
    printf("当前这个可执行文件是：%s\n", BUILD_MODE);
    printf("请分别运行 ./task1_debug 和 ./task1，对照上面两个函数的计时结果。\n");
    printf("\n");
    printf("用  objdump -d task1_debug > dbg.asm、objdump -d task1 > rel.asm\n");
    printf("反汇编后，在两个文件中分别找到 computeAverageScore 和 sortByAverage，\n");
    printf("可以看到下面这些差异（提速原因按影响从大到小排列）：\n");
    printf("\n");
    printf("1) 变量放在寄存器里，而不是栈上（最主要的差异）\n");
    printf("   Debug(-O0)：i、j、sum 在栈上都有固定槽位，如 -4(%%rbp)、-8(%%rbp)、\n");
    printf("   -12(%%rbp)，每用一次都要 mov 从栈读、算完再 mov 写回栈，一条 C 语句\n");
    printf("   对应好几条访存指令；\n");
    printf("   Release(-O2)：这些变量全部放进寄存器（eax/ecx/edx/xmm 等），累加直接\n");
    printf("   在寄存器里完成，内层循环几乎不碰栈。寄存器访问约 1 个时钟周期、没有\n");
    printf("   访存延迟，这是 Release 版提速最主要的来源。\n");
    printf("\n");
    printf("2) 除以 8 用的指令不同：idiv  ->  sar\n");
    printf("   Debug：sum / 8 被编译成  cltd; idivl，整数除法是最慢的算术指令，\n");
    printf("   要二三十个时钟周期；\n");
    printf("   Release：除数 8 是 2 的幂、分数又非负，编译器把它换成 sarl $3\n");
    printf("   （算术右移 3 位），只要 1 个时钟周期，结果完全相同。\n");
    printf("\n");
    printf("3) 学生记录的地址计算不同：imul 重算  ->  指针递增\n");
    printf("   Debug：每处理一个学生都用 imull $38 重新计算 s[i] 的起始地址；\n");
    printf("   Release：用“结构体指针 + 38”在循环里递增（add $38），下标乘法被\n");
    printf("   强度削弱；数组首地址、课程数 8 等循环不变量也被提到循环外面，\n");
    printf("   重复的地址计算全部消失。\n");
    printf("\n");
    printf("4) 循环的处理不同：保留跳转  ->  循环展开 + SIMD 自动向量化\n");
    printf("   Debug：8 门课的内层循规蹈矩地保留 8 次“比较 + 条件跳转”，分支预测\n");
    printf("   一旦失败就要清空流水线；\n");
    printf("   Release：内层循环次数固定为 8，编译器直接展开，并用 SSE/AVX 的 SIMD\n");
    printf("   指令（movsx / paddw 一类）一次读入多个分数并行相加，一条指令干\n");
    printf("   多条指令的活，这就是数据级并行。\n");
    printf("\n");
    printf("5) 栈帧和指令条数不同\n");
    printf("   Debug：每个函数都有 push %%rbp; mov %%rsp,%%rbp; sub $xx,%%rsp 建栈帧、\n");
    printf("   leave 撤栈帧，代码很长；\n");
    printf("   Release：省略帧指针（%%rbp 也当普通寄存器用），函数更紧凑，指令缓存\n");
    printf("   一次能装下更多循环体，取指、译码压力都更小。\n");
    printf("\n");
    printf("6) 这些差异对两个函数的影响不一样\n");
    printf("   computeAverageScore 是简单的数值循环，正好命中上面 1)~4) 的全部优化，\n");
    printf("   所以 Debug 与 Release 的时间差距往往最大；\n");
    printf("   sortByAverage 是冒泡排序，编译器只能做“程序优化”——把当前比较的\n");
    printf("   average 缓存在寄存器里、用连续几条 mov 完成 38 字节结构体交换、\n");
    printf("   减少重复地址计算，但它不会改变 O(n^2) 的比较次数。所以排序在\n");
    printf("   Release 下也变快，却不会出现数量级变化；要再快必须换算法——\n");
    printf("   这正是任务4 要做的事（提前退出、选择排序、快速排序、只排指针、\n");
    printf("   计数排序）。\n");
    printf("\n");
    printf("复现命令：\n");
    printf("  gcc -O0 -g -fno-pie -no-pie -o task1_debug task1.c\n");
    printf("  gcc -O2    -fno-pie -no-pie -o task1       task1.c\n");
    printf("  objdump -d task1_debug > dbg.asm\n");
    printf("  objdump -d task1       > rel.asm\n");
}

int main(void){
    double t_avg_us, t_sort_us;

    init_students(g_data, N);
    memcpy(g_origin, g_data, sizeof(g_data));

    printf("========== 实验二 任务1：C 语言学生成绩管理 ==========\n");
    printf("当前构建版本：%s\n", BUILD_MODE);
    printf("学生人数 N = %d，课程门数 = %d\n", N, COURSE_NUM);

    /* 先计算平均分，然后显示排序前的信息 */
    computeAverageScore(g_data, N);

    printf("\n---------- (1) 排序前的学生信息 ----------\n");
    print_table_header();
    { int i; for(i = 0; i < N; i++) print_student(&g_data[i]); }

    /* 对两个函数分别计时（计时在工作副本上做，不影响下面的显示） */
    memcpy(g_work, g_origin, sizeof(g_origin));
    t_avg_us  = time_average_us(N, REPEAT_AVG);
    t_sort_us = time_sort_us(N, REPEAT_SORT);

    /* 正式排一次序并显示排序后的信息 */
    sortByAverage(g_data, N);

    printf("\n---------- (2) 排序后的学生信息（按平均分从高到低）----------\n");
    print_table_header();
    { int i; for(i = 0; i < N; i++) print_student(&g_data[i]); }

    printf("\n---------- (3) 两个函数的时间开销 ----------\n");
    printf("computeAverageScore（计算平均成绩）：重复 %d 次，总耗时 %8.0f us，"
           "平均每次 %8.2f ns\n",
           REPEAT_AVG, t_avg_us, t_avg_us * 1000.0 / REPEAT_AVG);
    printf("sortByAverage      （按平均分排序）：重复 %d 次，总耗时 %8.0f us，"
           "平均每次 %8.2f ns\n",
           REPEAT_SORT, t_sort_us, t_sort_us * 1000.0 / REPEAT_SORT);
    printf("（排序时间已扣除每轮还原数据的 memcpy 时间；volatile 出口保证调用不被编译器删去）\n");

    print_debug_release_analysis();

    return 0;
}
