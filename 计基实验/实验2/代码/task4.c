/* ============================================================================
 * 计算机系统基础 实验二  任务4
 * 对“按平均成绩从高到低排序”函数采用算法优化、程序优化等多种手段进行优化，
 * 比较各版本的运行速度，并分析提高速度的原因。
 *
 * 环境：Linux x86-64（gcc）
 * 单源文件组织，全部代码都在本文件中，直接编译运行：
 *   gcc -O0 -g -fno-pie -no-pie -o task4_debug task4.c
 *   gcc -O2    -fno-pie -no-pie -o task4       task4.c
 *
 * 参与对比的 6 个版本：
 *   ① 基准版：冒泡排序（即任务1 里那个最基础的排序函数，O(n^2)）
 *   ② 程序优化：冒泡 + 提前退出标志
 *   ③ 程序优化：选择排序（减少数据搬移，当前最大值放寄存器）
 *   ④ 算法优化：库函数 qsort 直接排 38 字节结构体（快排，O(n log n)）
 *   ⑤ 算法优化 + 程序优化：qsort 只排 8 字节指针，最后顺序拷贝一次
 *   ⑥ 换算法：计数排序（非比较排序，O(n)，利用平均分 0~100 的小值域）
 *
 * 显示/校验用小数据量 N_SHOW，计时用大数据量 N_BENCH（最快版本只要几 us）。
 * ==========================================================================*/
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <sys/time.h>

#define N_SHOW        12        /* 显示和结果校验用的学生人数 */
#define N_BENCH       4096      /* 计时用的学生人数：数据量大，时间才测得准 */
#define BENCH_ROUNDS  7         /* 计时取 7 轮中最快的一轮 */
#define COURSE_NUM    8
#define MAX_AVERAGE   100       /* 平均分上限，计数排序要用到 */

struct student {
    char  name[8];
    char  sid[11];
    short scores[COURSE_NUM];
    short average;
};

static struct student g_data[N_SHOW];      /* 显示和校验用 */
static struct student g_bench[N_BENCH];    /* 计时用 */
static struct student g_work[N_BENCH];     /* 计时时排序的工作副本 */

/* 优化5、优化6 用到的指针数组和暂存数组：放静态区，避免占用大量栈空间 */
static struct student* g_idx[N_BENCH];
static struct student  g_tmp[N_BENCH];

/* ---------------- 通用小工具 ---------------- */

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

/* ---------------- 数据准备与显示 ---------------- */

static void init_students(struct student* s, int n){
    int i, j;
    memset(s, 0, sizeof(struct student) * n);

    snprintf(s[0].name, sizeof(s[0].name), "huangwx");
    snprintf(s[0].sid,  sizeof(s[0].sid),  "U202514828");
    for(j = 0; j < COURSE_NUM; j++)
        s[0].scores[j] = (short)(58 + (j * 37) % 43);

    for(i = 1; i < n; i++){
        snprintf(s[i].name, sizeof(s[i].name), "S%04d", i % 10000);
        snprintf(s[i].sid,  sizeof(s[i].sid),  "U202315%03d", i % 1000);
        for(j = 0; j < COURSE_NUM; j++)
            s[i].scores[j] = (short)(45 + (i * 37 + j * 53) % 56);   /* 45~100 */
    }
}

static void computeAverage(struct student* s, int n){
    int i, j;
    for(i = 0; i < n; i++){
        int sum = 0;
        for(j = 0; j < COURSE_NUM; j++) sum += s[i].scores[j];
        s[i].average = (short)(sum / COURSE_NUM);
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

/* ============ 基准版：冒泡排序（任务1 的排序函数）============
   按平均分从高到低排序；发现逆序就交换两个学生，
   一次交换要整体搬动 38 字节的 struct student。 */
static void sortByAverage_bubble(struct student* s, int n){
    int i, j;
    struct student t;
    for(i = 0; i < n - 1; i++){
        for(j = 0; j < n - 1 - i; j++){
            if(s[j].average < s[j + 1].average){
                t = s[j]; s[j] = s[j + 1]; s[j + 1] = t;
            }
        }
    }
}

/* ============ 程序优化：冒泡 + 提前退出标志 ============
   某一趟一次交换都没发生，说明数据已经有序，立即结束。
   对乱序数据帮助有限，对“几乎有序”的数据能省掉大量比较。 */
static void sortByAverage_bubble_flag(struct student* s, int n){
    int i, j, swapped;
    struct student t;
    for(i = 0; i < n - 1; i++){
        swapped = 0;
        for(j = 0; j < n - 1 - i; j++){
            if(s[j].average < s[j + 1].average){
                t = s[j]; s[j] = s[j + 1]; s[j + 1] = t;
                swapped = 1;
            }
        }
        if(!swapped) break;
    }
}

/* ============ 程序优化：选择排序（减少数据搬移 + 寄存器缓存）============
   冒泡平均要做 O(n^2) 次交换、每次搬 38 字节；选择排序每趟只交换 1 次，
   结构体赋值次数降到 O(n)。内层用“当前最大值 bv + 下标 bi”两个局部变量
   记录（-O2 下进寄存器），不再每次通过下标重新取 s[m].average。 */
static void sortByAverage_select(struct student* s, int n){
    int i, j, bi;
    short bv;
    struct student t;
    for(i = 0; i < n - 1; i++){
        bi = i;
        bv = s[i].average;
        for(j = i + 1; j < n; j++){
            if(s[j].average > bv){ bv = s[j].average; bi = j; }
        }
        if(bi != i){ t = s[i]; s[i] = s[bi]; s[bi] = t; }
    }
}

/* ============ 算法优化：库函数 qsort，直接排结构体 ============
   把 O(n^2) 的冒泡换成 O(n log n) 的快速排序。 */
static int cmp_struct_desc(const void* a, const void* b){
    const struct student* pa = (const struct student*)a;
    const struct student* pb = (const struct student*)b;
    return (int)pb->average - (int)pa->average;
}

static void sortByAverage_qsort_struct(struct student* s, int n){
    qsort(s, n, sizeof(struct student), cmp_struct_desc);
}

/* ============ 算法优化 + 程序优化：只排指针 ============
   先建一个指向各学生的指针数组，只对 8 字节的指针排序，
   最后按排好的顺序把学生数据整体顺序拷贝一次。
   排序过程中搬的是指针而不是 38 字节结构体，指针数组小、能全进 Cache。 */
static int cmp_ptr_desc(const void* a, const void* b){
    const struct student* pa = *(struct student* const*)a;
    const struct student* pb = *(struct student* const*)b;
    return (int)pb->average - (int)pa->average;
}

static void sortByAverage_qsort_ptr(struct student* s, int n){
    int i;
    for(i = 0; i < n; i++) g_idx[i] = &s[i];
    qsort(g_idx, n, sizeof(g_idx[0]), cmp_ptr_desc);
    for(i = 0; i < n; i++) g_tmp[i] = *g_idx[i];
    memcpy(s, g_tmp, sizeof(struct student) * n);
}

/* ============ 换算法：计数排序（非比较排序，O(n)）============
   平均分是 0~100 的整数、值域很小，直接用“桶”统计：
   先数每个分数多少人，再算每个分数在结果中的起始位置，
   最后扫一遍把学生放到该放的位置上，整个过程一次比较都不做。 */
static void sortByAverage_count(struct student* s, int n){
    static int cnt[MAX_AVERAGE + 1];
    int i, v, pos;
    for(v = 0; v <= MAX_AVERAGE; v++) cnt[v] = 0;
    for(i = 0; i < n; i++) cnt[s[i].average]++;
    pos = 0;
    for(v = MAX_AVERAGE; v >= 0; v--){        /* 从高分到低分安排位置 */
        int c = cnt[v];
        cnt[v] = pos;
        pos += c;
    }
    for(i = 0; i < n; i++) g_tmp[cnt[s[i].average]++] = s[i];
    memcpy(s, g_tmp, sizeof(struct student) * n);
}

/* ---------------- 正确性校验与计时 ---------------- */

/* 校验 out：平均分序列必须与基准版 order 完全相同、且从高到低，
   同时每个姓名在原始数据 src 里出现且只出现一次（没丢人、没重复）。 */
static int check_result(const struct student* order, const struct student* src,
                        const struct student* out, int n){
    static int used[N_SHOW];
    int i, j, ok = 1;
    for(i = 0; i < n; i++) used[i] = 0;
    for(i = 0; i < n; i++){
        if(out[i].average != order[i].average) ok = 0;
        if(i > 0 && out[i - 1].average < out[i].average) ok = 0;
        for(j = 0; j < n; j++)
            if(!used[j] && strcmp(out[i].name, src[j].name) == 0){ used[j] = 1; break; }
        if(j == n) ok = 0;
    }
    return ok;
}

static void check_one(const char* name, void (*f)(struct student*, int),
                      const struct student* order, const struct student* src, int n){
    static struct student t[N_SHOW];
    memcpy(t, src, sizeof(struct student) * n);
    f(t, n);
    padv(name, 34);
    printf("%s\n", check_result(order, src, t, n)
                   ? "[正确] 与基准版的顺序完全一致"
                   : "[错误] 结果与基准版不一致");
}

/* 每轮先把一份相同的“乱序数据”拷进工作副本（拷贝不计入时间），
   再只对排序本身计时；取 BENCH_ROUNDS 轮中最快的一轮。
   每个版本排的都是同一份乱序数据，比较才公平。 */
static double bench_once_us(void (*f)(struct student*, int),
                            const struct student* src, int n){
    long long best = -1, t0, t1;
    int k;
    for(k = 0; k < BENCH_ROUNDS; k++){
        memcpy(g_work, src, sizeof(struct student) * n);
        t0 = current_micros();
        f(g_work, n);
        t1 = current_micros();
        if(best < 0 || t1 - t0 < best) best = t1 - t0;
    }
    if(best < 1) best = 1;              /* 1 微秒是 gettimeofday 的分辨率下限 */
    return (double)best;
}

static void time_row(const char* name, double us, double base_us){
    char sp[24];
    if(base_us > 0) snprintf(sp, sizeof(sp), "%.2fx", base_us / us);
    else            snprintf(sp, sizeof(sp), "-");
    padv(name, 34);
    printf("%-12.1f %-10s\n", us, sp);
}

int main(void){
    static struct student ref[N_SHOW];
    int i;
    double t_bub, t_flag, t_sel, t_qs, t_qp, t_cnt;

    init_students(g_data, N_SHOW);
    computeAverage(g_data, N_SHOW);
    init_students(g_bench, N_BENCH);
    computeAverage(g_bench, N_BENCH);

    printf("========== 实验二 任务4：排序函数的算法优化 ==========\n");
    printf("排序要求：按平均成绩从高到低\n");
    printf("显示和结果校验用 N = %d 个学生；计时单独用 N = %d 个学生\n", N_SHOW, N_BENCH);
    printf("（数据量大一些时间才测得准：最快的版本只要几微秒，而计时精度是 1 微秒）\n");

    printf("\n---------- (1) 排序前的学生信息（N = %d）----------\n", N_SHOW);
    print_table_header();
    for(i = 0; i < N_SHOW; i++) print_student(&g_data[i]);

    memcpy(ref, g_data, sizeof(g_data));
    sortByAverage_bubble(ref, N_SHOW);          /* 基准版结果作为“标准答案” */

    printf("\n---------- (2) 排序后的学生信息（基准版冒泡排序的结果）----------\n");
    print_table_header();
    for(i = 0; i < N_SHOW; i++) print_student(&ref[i]);

    printf("\n---------- (3) 各版本排序结果的正确性校验 ----------\n");
    check_one("基准版：冒泡排序（任务1）",   sortByAverage_bubble,       ref, g_data, N_SHOW);
    check_one("优化1：冒泡 + 提前退出标志",  sortByAverage_bubble_flag,  ref, g_data, N_SHOW);
    check_one("优化2：选择排序",             sortByAverage_select,       ref, g_data, N_SHOW);
    check_one("优化3：qsort 直接排结构体",   sortByAverage_qsort_struct, ref, g_data, N_SHOW);
    check_one("优化4：qsort 只排指针",       sortByAverage_qsort_ptr,    ref, g_data, N_SHOW);
    check_one("优化5：计数排序",             sortByAverage_count,        ref, g_data, N_SHOW);

    printf("\n---------- (4) 运行时间对比（N = %d，每轮排同一份乱序数据，取 %d 轮最快值）----------\n",
           N_BENCH, BENCH_ROUNDS);
    padv("实现", 34);
    padv("单次(us)", 13);
    padv("加速比", 10);
    putchar('\n');

    t_bub  = bench_once_us(sortByAverage_bubble,        g_bench, N_BENCH);
    t_flag = bench_once_us(sortByAverage_bubble_flag,   g_bench, N_BENCH);
    t_sel  = bench_once_us(sortByAverage_select,        g_bench, N_BENCH);
    t_qs   = bench_once_us(sortByAverage_qsort_struct,  g_bench, N_BENCH);
    t_qp   = bench_once_us(sortByAverage_qsort_ptr,     g_bench, N_BENCH);
    t_cnt  = bench_once_us(sortByAverage_count,         g_bench, N_BENCH);

    time_row("基准版：冒泡排序（任务1）",      t_bub,  t_bub);
    time_row("优化1：冒泡 + 提前退出标志",     t_flag, t_bub);
    time_row("优化2：选择排序",                t_sel,  t_bub);
    time_row("优化3：qsort 直接排结构体",      t_qs,   t_bub);
    time_row("优化4：qsort 只排指针",          t_qp,   t_bub);
    time_row("优化5：计数排序",                t_cnt,  t_bub);

    printf("\n---------- (5) 优化手段与提速原理分析 ----------\n");
    printf("1) 冒泡 + 提前退出标志（程序优化）\n");
    printf("   原来的冒泡无论如何都要跑满 n(n-1)/2 次比较；加 swapped 标志后，\n");
    printf("   某一趟一次交换都没发生就说明已经有序，可以立即结束。\n");
    printf("   对乱序数据帮助很小（只省下最后几趟），对“几乎有序”的数据才明显。\n");
    printf("2) 选择排序（减少数据搬移 + 程序优化）\n");
    printf("   冒泡平均要做 O(n^2) 次交换、每次搬 38 字节；选择排序每趟只交换 1 次，\n");
    printf("   结构体赋值次数降到 O(n)。另外内层循环把“当前最大分”和它的下标放在\n");
    printf("   局部变量里（-O2 下进寄存器），不再每次通过下标重新取 s[m].average，\n");
    printf("   省掉大量访存。\n");
    printf("3) qsort 直接排结构体（算法优化：O(n^2) -> O(n log n)）\n");
    printf("   换成库函数 qsort（内部是快速排序），比较次数从 O(n^2) 降到 O(n log n)，\n");
    printf("   n = 4096 时比较次数从约 840 万次降到约 5 万次，这是数量级的差别；\n");
    printf("   但每次交换仍要搬 38 字节结构体，搬移数据量还不小。\n");
    printf("4) qsort 只排指针（算法优化 + 程序优化）\n");
    printf("   真正需要移动的只是“谁排在前面”。先用指针数组指向各学生，只对 8 字节\n");
    printf("   的指针排序，最后按顺序把结构体整体顺序拷贝一次。排序期间搬移的数据\n");
    printf("   从 O(n log n)*38 字节降到 O(n log n)*8 字节；指针数组只有 32KB，\n");
    printf("   能整个放进 L1/L2 Cache，访存效率更高。\n");
    printf("5) 计数排序（换算法：非比较排序，O(n)）\n");
    printf("   平均分是 0~100 的整数、值域很小，可以“桶计数”：先统计每个分数的人数，\n");
    printf("   再算出每个分数的起始位置，最后扫一遍直接归位。整个过程不需要任何\n");
    printf("   比较，时间复杂度 O(n + 值域)，n 越大优势越大，是这些版本里最快的。\n");
    printf("   代价是需要额外的计数/暂存数组，而且只适用于“整数、值域较小”的键。\n");
    printf("6) 与任务1（Debug/Release）的关系\n");
    printf("   编译器优化（-O2）能做寄存器分配、指令级优化，但不会改变冒泡 O(n^2)\n");
    printf("   的比较次数；而本任务的优化3~5 是算法层面的改变，复杂度直接下降，\n");
    printf("   所以加速比随 n 增大越来越悬殊——这说明“算法优化优先于指令级优化”。\n");
    printf("   用 -O0 -g 编成 Debug 版再运行，所有版本绝对时间都会变长，但\n");
    printf("   “计数排序 / qsort 远快于冒泡”的结论不变。\n");

    return 0;
}
