#include "definition.h"

/* 紧凑记录是变长的：name\0 + age(2) + score(4) + remark\0
   只能顺着 buf 一个字段一个字段地解析，直到把 len 个字节读完。
   除了 buf、len、s 之外不使用任何其他信息 */
int restore_student(char* buf, int len, struct student* s){
    char* end = buf + len;
    int n = 0;
    int j;

    while(buf < end){
        for(j = 0; buf < end && *buf != '\0'; j++){
            s[n].name[j] = *buf++;
        }
        s[n].name[j] = '\0';
        buf++;

        for(j = 0; j < 2; j++){
            ((char*)&s[n].age)[j] = *buf++;
        }

        for(j = 0; j < 4; j++){
            ((char*)&s[n].score)[j] = *buf++;
        }

        for(j = 0; buf < end && *buf != '\0'; j++){
            s[n].remark[j] = *buf++;
        }
        s[n].remark[j] = '\0';
        buf++;

        n++;
    }

    return n;
}