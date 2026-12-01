set pagination off
set debuginfod enabled off
break 任务1/main.c:119
run
x/40xb message
x/16xb &old_s[0]
p sizeof(struct student)
p sizeof(old_s)
p (char*)&old_s[1] - (char*)&old_s[0]
p (char*)&old_s[0].age - (char*)&old_s[0]
p (char*)&old_s[0].score - (char*)&old_s[0]
p (char*)&old_s[0].remark - (char*)&old_s[0]
