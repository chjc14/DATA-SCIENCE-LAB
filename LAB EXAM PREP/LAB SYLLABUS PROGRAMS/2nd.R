data(iris)
summary(iris)

subset1<-subset(iris,Sepal.Length>6)
print(subset1)


student<-data.frame(
  name=c("Jishnu","Kiran","Ajay","Nitish"),
  marks=c(94,92,88,89),
  age=c(19,21,202,20)
)
print(student)

summary(student)



result<-subset(student,marks>90)
print(result)