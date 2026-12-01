#include <stdio.h>
#include <string.h>
#include "definition.h"

static void dump(const char* tag, unsigned char* p, int count){
    int i;
    printf("========== %s ==========\n", tag);
    for(i = 0; i < count; i++){
        printf("%02X ", p[i]);
        if((i + 1) % 16 == 0) printf("\n");
    }
    if(count % 16 != 0) printf("\n");
}

/* 2 的 n 次幂，不引入 math.h */
static double pow2i(int n){
    double r = 1.0;
    int k;
    if(n >= 0) for(k = 0; k < n; k++) r *= 2.0;
    else       for(k = 0; k < -n; k++) r /= 2.0;
    return r;
}

/* 按显示宽度左对齐，中文按 2 列 */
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

/* 把 n 个字节写成 "XX XX ... " */
static void hexstr(char* out, const unsigned char* p, int n){
    char* q = out;
    int i;
    for(i = 0; i < n; i++) q += sprintf(q, "%02X ", p[i]);
    *q = '\0';
}

/* (7) 表格的一行 */
static void row(const char* c1, const char* c2, int off, int size,
                const char* hex, const char* note){
    char num[16];
    padv(c1, 8); padv(c2, 12);
    sprintf(num, "%d", off);  padv(num, 8);
    sprintf(num, "%d", size); padv(num, 8);
    padv(hex, 36);
    fputs(note, stdout);
    putchar('\n');
}

int main(){
    struct student old_s[N] = {
        {"huangwx", 19, 28.0f,   "very good"},
        {"zhang",   22, 96.0f,   "Do a good job"},
        {"wangwu",  23, 64.0f,   "just so so"},
        {"lisi",    19, 32.25f,  "be careful"},
        {"nl234",   25, 1234.5f, "this is a test"}
    };
    struct student new_s[N];
    char message[2048];
    int len1, len2, total_len, n, i;
    unsigned u;
    int sign, exp, frac;
    char bin[33], mbin[24], hexbuf[64];
    int off_age, off_score, off_remark, gap;

    off_age    = (int)((char*)&old_s[0].age    - (char*)&old_s[0]);
    off_score  = (int)((char*)&old_s[0].score  - (char*)&old_s[0]);
    off_remark = (int)((char*)&old_s[0].remark - (char*)&old_s[0]);
    gap        = off_score - off_age - (int)sizeof(short);

    /* 压缩前 */
    printf("========== 压缩前 old_s ==========\n");
    for(i = 0; i < N; i++){
        printf("name = %-8s age = %d, score = %g, remark = %s\n",
               old_s[i].name, old_s[i].age, old_s[i].score, old_s[i].remark);
    }
    printf("压缩前的长度：sizeof(old_s) = %d 字节（每条 %d 字节，含 %d 字节对齐填充）\n",
           (int)sizeof(old_s), (int)sizeof(struct student), gap);

    /* 压缩 */
    len1 = pack_student_bytebybyte(old_s,     2, message);
    len2 = pack_student_whole    (old_s + 2, 3, message + len1);
    total_len = len1 + len2;

    printf("\n========== 压缩结果 ==========\n");
    printf("pack_student_bytebybyte 压缩前 2 人，返回 %d 字节\n", len1);
    printf("pack_student_whole      压缩后 3 人，返回 %d 字节\n", len2);
    printf("压缩后的长度：total_len = %d 字节\n", total_len);
    printf("比 sizeof(old_s) 少 %d 字节\n", (int)sizeof(old_s) - total_len);

    printf("\n紧凑存放时每条记录占的字节数（姓名+1 + 2 + 4 + 备注+1）：\n");
    for(i = 0; i < N; i++){
        printf("  [%d] %-8s %-16s %d + 2 + 4 + %d = %d 字节\n", i,
               old_s[i].name, old_s[i].remark,
               (int)strlen(old_s[i].name) + 1, (int)strlen(old_s[i].remark) + 1,
               (int)(strlen(old_s[i].name) + 1 + 2 + 4 + strlen(old_s[i].remark) + 1));
    }

    /* 解压 */
    n = restore_student(message, total_len, new_s);
    printf("\n========== 解压后 new_s ==========\n");
    printf("解压人数：%d\n", n);
    for(i = 0; i < n; i++){
        printf("name = %-8s age = %d, score = %g, remark = %s\n",
               new_s[i].name, new_s[i].age, new_s[i].score, new_s[i].remark);
    }

    printf("\n");
    dump("(5) message 前 40 字节", (unsigned char*)message, 40);

    memcpy(&u, &old_s[0].score, 4);
    sign = (int)((u >> 31) & 1);
    exp  = (int)((u >> 23) & 0xFF);
    frac = (int)(u & 0x7FFFFF);
    for(i = 0; i < 32; i++) bin[i]  = ((u    >> (31 - i)) & 1) ? '1' : '0';
    for(i = 0; i < 23; i++) mbin[i] = ((frac >> (22 - i)) & 1) ? '1' : '0';
    bin[32]  = '\0';
    mbin[23] = '\0';

    printf("\n========== (6) 第 0 个学生 score 的浮点编码 ==========\n");
    printf("score = %g\n", old_s[0].score);
    printf("十六进制编码 = 0x%08X\n", u);
    printf("二进制编码   = %s\n", bin);
    printf("               SEEEEEEEEMMMMMMMMMMMMMMMMMMMMMMM\n");
    printf("符号位 S = %d                     （0 正 1 负）\n", sign);
    printf("阶码   E = %d (0x%02X)             （减偏置 127 得实际指数 %d）\n",
           exp, exp, exp - 127);
    printf("尾数   M = 0x%06X = %s\n", frac, mbin);
    printf("真值 = 1.%s(二进制) x 2^%d = %g\n",
           mbin, exp - 127,
           (1.0 + (double)frac / 8388608.0) * pow2i(exp - 127) * (sign ? -1.0 : 1.0));
    {
        unsigned char* p = (unsigned char*)&old_s[0].score;
        printf("内存中的字节（小端）= %02X %02X %02X %02X，与上面的 0x%08X 一致\n",
               p[0], p[1], p[2], p[3], u);
    }

    printf("\n========== (7) 结构体中各成员的存放规律 ==========\n");
    printf("结构体数组的元素按声明顺序连续存放：相邻元素地址相差 %d 字节 = sizeof(struct student)\n",
           (int)((char*)&old_s[1] - (char*)&old_s[0]));

    printf("\n以 old_s[0] 为例，各成员在内存中的位置和字节：\n");
    padv("成员", 8); padv("类型", 12); padv("偏移", 8);
    padv("大小", 8); padv("内存字节", 36); printf("说明\n");

    hexstr(hexbuf, (unsigned char*)old_s[0].name, 8);
    row("name", "char[8]", 0, 8, hexbuf, "字符串按字节连续存放，以 '\\0' 结尾");

    hexstr(hexbuf, (unsigned char*)&old_s[0].age, 2);
    row("age", "short", off_age, 2, hexbuf, "2 字节，低位字节在低地址（小端）");

    hexstr(hexbuf, (unsigned char*)&old_s[0] + off_age + 2, gap);
    row("(填充)", "-", off_age + 2, gap, hexbuf, "为对齐插入");

    hexstr(hexbuf, (unsigned char*)&old_s[0].score, 4);
    row("score", "float", off_score, 4, hexbuf, "4 字节，小端 + IEEE 单精度编码");

    hexstr(hexbuf, (unsigned char*)old_s[0].remark, 10);
    strcat(hexbuf, "...");
    row("remark", "char[200]", off_remark, 200, hexbuf, "字符串，以 '\\0' 结尾");

    printf("\n存放规律总结：\n");
    printf("  1) 结构体数组的元素按声明顺序连续、等距存放，相邻元素间隔 = %d 字节；\n",
           (int)sizeof(struct student));
    printf("  2) 字符串（char 数组）按字节顺序存放，以 '\\0' 结束；'\\0' 之后的字节没有意义，在结构体里残留，在 message 里不再写入；\n");
    printf("  3) short 占 2 字节，低位字节放在低地址，即小端存放：age = %d 存成 %02X %02X；\n",
           old_s[0].age, ((unsigned char*)&old_s[0].age)[0], ((unsigned char*)&old_s[0].age)[1]);
    printf("  4) float 占 4 字节，同样是小端，并且按 IEEE 单精度编码：score = %g 存成 %02X %02X %02X %02X；\n",
           old_s[0].score,
           ((unsigned char*)&old_s[0].score)[0], ((unsigned char*)&old_s[0].score)[1],
           ((unsigned char*)&old_s[0].score)[2], ((unsigned char*)&old_s[0].score)[3]);
    printf("  5) 为了让 float 落在 4 的倍数偏移上，age 之后插入了 %d 字节填充（偏移 %d~%d），\n",
           gap, off_age + 2, off_score - 1);
    printf("     所以 sizeof(struct student) = %d；紧凑存放时只写有效字节，第 0 条只要 %d 字节。\n",
           (int)sizeof(struct student),
           (int)(strlen(old_s[0].name) + 1 + 2 + 4 + strlen(old_s[0].remark) + 1));

    return 0;
}
