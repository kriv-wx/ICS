#define main original_task4_main
#include "../代码/task4.c"
#undef main
static struct student source[N_BENCH],work[N_BENCH],canonical[N_BENCH],verify[N_BENCH];
static int cmp_record(const void *a,const void *b){return memcmp(a,b,sizeof(struct student));}
int main(void) {
  void (*f[])(struct student*,int)={sortByAverage_bubble,sortByAverage_bubble_flag,sortByAverage_select,sortByAverage_qsort_struct,sortByAverage_qsort_ptr,sortByAverage_count};
  const char* names[]={"bubble","bubble_flag","select","qsort_struct","qsort_ptr","count"};
  for(int t=0;t<3;t++) {
    init_students(source,N_BENCH);computeAverage(source,N_BENCH);
    if(t==1) sortByAverage_count(source,N_BENCH);
    if(t==2) for(int i=0;i<N_BENCH;i++)source[i].average=75;
    memcpy(canonical,source,sizeof(source));qsort(canonical,N_BENCH,sizeof(struct student),cmp_record);
    for(int v=0;v<6;v++) {
      memcpy(work,source,sizeof(source));f[v](work,N_BENCH);
      for(int i=1;i<N_BENCH;i++)if(work[i-1].average<work[i].average){printf("FAIL order %s case=%d\n",names[v],t);return 1;}
      memcpy(verify,work,sizeof(work));qsort(verify,N_BENCH,sizeof(struct student),cmp_record);
      if(memcmp(canonical,verify,sizeof(work))){printf("FAIL records %s case=%d\n",names[v],t);return 1;}
      printf("PASS: %s n=4096 dataset=%d, descending and full record multiset\n",names[v],t);
    }
  }
  return 0;
}
