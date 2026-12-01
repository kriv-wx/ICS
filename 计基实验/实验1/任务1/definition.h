#ifndef DEFINITION_H
#define DEFINITION_H

#define N 5

struct student {
    char name[8];
    short age;
    float score;
    char remark[200];
};

int pack_student_bytebybyte(struct student* s, int sno, char* buf);

int pack_student_whole(struct student* s, int sno, char* buf);

int restore_student(char* buf, int len, struct student* s);

#endif