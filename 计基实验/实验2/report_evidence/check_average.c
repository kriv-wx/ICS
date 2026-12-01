#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stddef.h>
struct student { char name[8]; char sid[11]; short scores[8]; short average; };
extern void computeAverageScore_asm(struct student*,int);
extern void computeAverageScore_asm_reg(struct student*,int);
extern void computeAverageScore_asm_unroll(struct student*,int);
extern void computeAverageScore_asm_sse(struct student*,int);
int main(void) {
  typedef void (*fn)(struct student*,int);
  fn f[]={computeAverageScore_asm,computeAverageScore_asm_reg,computeAverageScore_asm_unroll,computeAverageScore_asm_sse};
  const char* names[]={"base","register","unroll","SSE"};
  int counts[]={0,1,2,3,63,64,65};
  unsigned seed=20261114;
  printf("sizeof=%zu scores_offset=%zu average_offset=%zu\n",sizeof(struct student),offsetof(struct student,scores),offsetof(struct student,average));
  for(int k=0;k<7;k++) for(int trial=0;trial<3;trial++) {
    struct student src[67],ref[67],out[67];
    memset(src,0,sizeof(src));
    for(int i=0;i<67;i++) { src[i].average=-1234; for(int j=0;j<8;j++){ seed=seed*1664525u+1013904223u; src[i].scores[j]=trial==0?0:trial==1?100:(short)(seed%101); }}
    memcpy(ref,src,sizeof(src));
    int n=counts[k];
    for(int i=1;i<n+1;i++){int sum=0; for(int j=0;j<8;j++)sum+=ref[i].scores[j]; ref[i].average=sum/8;}
    for(int v=0;v<4;v++) {memcpy(out,src,sizeof(src)); f[v](out+1,n); if(memcmp(out,ref,sizeof(src))){printf("FAIL %s n=%d case=%d\n",names[v],n,trial); return 1;}}
  }
  puts("PASS: 4 implementations x 7 sizes x 3 datasets, full records and guards checked");
  struct student neg={0}; neg.scores[0]=-1;
  for(int v=0;v<4;v++){neg.average=123;f[v](&neg,1);printf("negative sum=-1: %s result=%d (C truncation=0)\n",names[v],neg.average);}
  return 0;
}
