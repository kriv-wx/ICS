/* 计算机系统基础 实验一 任务2：位运算等效实现
   xxx() 为受限制版（只能用题目指定的运算符并满足次数上限），xxx_standard() 为比对基准 */
#include <stdio.h>

/* ------------------- 受限制版 ------------------- */

/* absVal：|x|。s = x>>31 是符号掩码，(x+s)^s 相当于求补。3 次运算 */
int absVal(int x){
    int s = x >> 31;
    return (x + s) ^ s;
}

/* negate：-x，即 ~x + 1。2 次运算 */
int negate(int x){
    return ~x + 1;
}

/* bitAnd：实现 & 。德摩根律 ~(~x | ~y) */
int bitAnd(int x, int y){
    return ~(~x | ~y);
}

/* bitOr：实现 | 。德摩根律 ~(~x & ~y) */
int bitOr(int x, int y){
    return ~(~x & ~y);
}

/* bitXor：实现 ^ 。先写成 (x & ~y) | (~x & y)，再用德摩根去掉 | */
int bitXor(int x, int y){
    return ~( ~(x & ~y) & ~(~x & y) );
}

/* isTmax：判断 0x7FFFFFFF。它满足 ~x == x+1，再用 !!~x 排除同样满足的 -1 */
int isTmax(int x){
    int eq       = !(~x ^ (x + 1));
    int not_neg1 = !!~x;
    return eq & not_neg1;
}

/* bitCount：统计 1 的个数。并行加法，每 2→4→8→16→32 位逐级归并。25 次运算 */
int bitCount(int x){
    int m1  = 0x55555555;
    int m2  = 0x33333333;
    int m4  = 0x0F0F0F0F;
    int m8  = 0x00FF00FF;
    int m16 = 0x0000FFFF;
    int t = (x & m1) + ((x >> 1) & m1);
    t = (t & m2) + ((t >> 2) & m2);
    t = (t & m4) + ((t >> 4) & m4);
    t = (t & m8) + ((t >> 8) & m8);
    t = (t & m16) + ((t >> 16) & m16);
    return t;
}

/* bitMask：生成 [lowbit, highbit] 全 1 的掩码。lo 是 lowbit 以上全 1，
   hi 是 highbit 以上全 1，lo ^ hi 正好剩中间一段。用 ~0u 避免移 32 位的未定义行为。6 次运算 */
int bitMask(int highbit, int lowbit){
    int hi = (int)((~0u << highbit) << 1);
    int lo = (int)(~0u << lowbit);
    return lo ^ hi;
}

/* addOK：x + y 溢出返回 1。只有同号相加才可能溢出，且溢出时和的符号位与 x 不同。10 次运算 */
int addOK(int x, int y){
    int sum  = x + y;
    int sx = x >> 31, sy = y >> 31, ss = sum >> 31;
    int same = ~(sx ^ sy);
    int diff = sx ^ ss;
    return !!(same & diff);
}

/* byteSwap：交换第 n、m 个字节。两个字节异或得到差异位，再把差异位异或回这两个位置。11 次运算 */
int byteSwap(int x, int n, int m){
    int ns = n << 3, ms = m << 3;
    int nb = (x >> ns) & 0xFF;
    int mb = (x >> ms) & 0xFF;
    int diff = nb ^ mb;
    return x ^ ((diff << ns) | (diff << ms));
}

/* bang：实现 !x 。x 与 -x 的最高位只有在 x = 0 时才同时为 0。5 次运算 */
int bang(int x){
    return ((x | (~x + 1)) >> 31) + 1;
}

/* bitParity：1 的个数为奇数返回 1。折半异或到底，最低位即全部 32 位的奇偶性。11 次运算
   题目写的是"奇数个 0"，但 32 是偶数，两种说法结果相同 */
int bitParity(int x){
    x = x ^ (x >> 16);
    x = x ^ (x >> 8);
    x = x ^ (x >> 4);
    x = x ^ (x >> 2);
    x = x ^ (x >> 1);
    return x & 1;
}

/* ------------------- 标准版 ------------------- */
int absVal_standard(int x) { return (x < 0) ? -x : x; }

int negate_standard(int x) { return -x; }

int bitAnd_standard(int x, int y) { return x & y; }

int bitOr_standard(int x, int y) { return x | y; }

int bitXor_standard(int x, int y) { return x ^ y; }

int isTmax_standard(int x) { return x == 0x7FFFFFFF; }

int bitCount_standard(int x){
    int count = 0;
    for (int i = 0; i < 32; i++) {
        count += (x >> i) & 1;
    }
    return count;
}

int bitMask_standard(int highbit, int lowbit){
    int mask = 0;
    for (int i = lowbit; i <= highbit; i++) {
        mask |= (int)(1u << i);
    }
    return mask;
}

int addOK_standard(int x, int y){
    long long sum = (long long)x + (long long)y;
    return (sum > 0x7FFFFFFFLL || sum < -0x80000000LL) ? 1 : 0;
}

int byteSwap_standard(int x, int n, int m){
    char* p = (char*)&x;
    char t = p[n];
    p[n] = p[m];
    p[m] = t;
    return x;
}

int bang_standard(int x) { return x == 0; }

int bitParity_standard(int x){
    int p = 0;
    for (int i = 0; i < 32; i++) {
        p ^= (x >> i) & 1;
    }
    return p;
}

/* ------------------- 自动测试 ------------------- */
static int g_pass = 0;
static int g_fail = 0;

static void ck(const char* fname, const char* args, int got, int want){
    if (got == want) {
        g_pass++;
    } else {
        g_fail++;
        printf("    [不一致] %s(%s)：受限制版 = 0x%08X (%d)，标准版 = 0x%08X (%d)\n",
               fname, args, (unsigned)got, got, (unsigned)want, want);
    }
}

static const int VALS[] = {
    0, 1, 2, 3, 5, 7, 255, 256, 12345, -1, -2, -3, -12345,
    0x7FFFFFFF, (int)0x80000000u, 0x55555555, (int)0xAAAAAAAAu,
    0x0F0F0F0F, (int)0xDEADBEEFu, 0x01010101
};
#define NVAL ((int)(sizeof(VALS) / sizeof(VALS[0])))

static void test_1arg(const char* fname, int (*f)(int), int (*st)(int)){
    char buf[32];
    int bad_before = g_fail;
    for (int i = 0; i < NVAL; i++) {
        sprintf(buf, "0x%08X", (unsigned)VALS[i]);
        ck(fname, buf, f(VALS[i]), st(VALS[i]));
    }
    printf("  %-10s %-4s  对比 %d 组\n", fname, (g_fail == bad_before) ? "[通过]" : "[失败]", NVAL);
}

static void test_2arg(const char* fname, int (*f)(int, int), int (*st)(int, int)){
    char buf[48];
    int bad_before = g_fail, n = 0;
    for (int i = 0; i < NVAL; i++) {
        for (int j = 0; j < NVAL; j++) {
            sprintf(buf, "0x%08X, 0x%08X", (unsigned)VALS[i], (unsigned)VALS[j]);
            ck(fname, buf, f(VALS[i], VALS[j]), st(VALS[i], VALS[j]));
            n++;
        }
    }
    printf("  %-10s %-4s  对比 %d 组\n", fname, (g_fail == bad_before) ? "[通过]" : "[失败]", n);
}

static void test_bitMask(void){
    char buf[48];
    int bad_before = g_fail, n = 0;
    for (int h = 0; h <= 31; h++) {
        for (int l = 0; l <= h; l++) {
            sprintf(buf, "%d, %d", h, l);
            ck("bitMask", buf, bitMask(h, l), bitMask_standard(h, l));
            n++;
        }
    }
    printf("  %-10s %-4s  对比 %d 组\n", "bitMask", (g_fail == bad_before) ? "[通过]" : "[失败]", n);
}

static void test_byteSwap(void){
    char buf[48];
    int bad_before = g_fail, n = 0;
    for (int i = 0; i < NVAL; i++) {
        for (int a = 0; a < 4; a++) {
            for (int b = 0; b < 4; b++) {
                sprintf(buf, "0x%08X, %d, %d", (unsigned)VALS[i], a, b);
                ck("byteSwap", buf, byteSwap(VALS[i], a, b), byteSwap_standard(VALS[i], a, b));
                n++;
            }
        }
    }
    printf("  %-10s %-4s  对比 %d 组\n", "byteSwap", (g_fail == bad_before) ? "[通过]" : "[失败]", n);
}

int main(void){
    printf("========== 任务2 位运算等效性自测 ==========\n");

    test_1arg ("absVal",    absVal,    absVal_standard);
    test_1arg ("negate",    negate,    negate_standard);
    test_2arg ("bitAnd",    bitAnd,    bitAnd_standard);
    test_2arg ("bitOr",     bitOr,     bitOr_standard);
    test_2arg ("bitXor",    bitXor,    bitXor_standard);
    test_1arg ("isTmax",    isTmax,    isTmax_standard);
    test_1arg ("bitCount",  bitCount,  bitCount_standard);
    test_bitMask();
    test_2arg ("addOK",     addOK,     addOK_standard);
    test_byteSwap();
    test_1arg ("bang",      bang,      bang_standard);
    test_1arg ("bitParity", bitParity, bitParity_standard);

    printf("-------------------------------------------\n");
    printf("总计比对 %d 组：一致 %d 组，不一致 %d 组\n", g_pass + g_fail, g_pass, g_fail);
    printf("%s\n", (g_fail == 0) ? "全部 12 个等效运算的结果都与标准版相同。"
                                 : "存在不一致，请检查上面的 [不一致] 行。");
    return (g_fail == 0) ? 0 : 1;
}
