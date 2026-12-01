#include "definition.h"
#include <string.h>

/* 逐字节写入。字符串只写 strlen+1 字节（含结尾的 '\0'），不补齐到数组长度 */
int pack_student_bytebybyte(struct student* s, int sno, char* buf){
    char* start = buf;
    int i, j;

    for(i = 0; i < sno; i++){
        for(j = 0; s[i].name[j] != '\0'; j++){
            *buf++ = s[i].name[j];
        }
        *buf++ = '\0';

        for(j = 0; j < 2; j++){
            *buf++ = ((char*)&s[i].age)[j];
        }

        for(j = 0; j < 4; j++){
            *buf++ = ((char*)&s[i].score)[j];
        }

        for(j = 0; s[i].remark[j] != '\0'; j++){
            *buf++ = s[i].remark[j];
        }
        *buf++ = '\0';
    }

    return (int)(buf - start);
}

/* short、float 各用一条语句整体写入，字符串用 strcpy 写入（写入 strlen+1 字节） */
int pack_student_whole(struct student* s, int sno, char* buf){
    char* start = buf;
    int i;

    for(i = 0; i < sno; i++){
        strcpy(buf, s[i].name);
        buf += strlen(s[i].name) + 1;

        *(short*)buf = s[i].age;
        buf += 2;

        *(float*)buf = s[i].score;
        buf += 4;

        strcpy(buf, s[i].remark);
        buf += strlen(s[i].remark) + 1;
    }

    return (int)(buf - start);
}