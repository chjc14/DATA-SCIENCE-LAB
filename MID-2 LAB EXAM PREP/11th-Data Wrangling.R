#install.packages("dplyr")
library(dplyr)

student<-data.frame(
  name=c("Jishnu","Akshay","Asrith","Pranavi"),
  age=c(19,20,21,20),
  marks=c(96,82,76,60),
  dept=c("cse","ece","cse","it")
)

print(student)

print(select(student,name,dept))

print(filter(student,marks>80))

print(arrange(student,marks))

group_data<-group_by(student,dept)

print(group_data)

student<-mutate(student,result=ifelse(marks>=80,"p","f"))

print(student)