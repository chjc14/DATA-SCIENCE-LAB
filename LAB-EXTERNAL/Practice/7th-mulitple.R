data<-mtcars
model<-lm(mpg~hp+wt,data=data)
summary(model)
new_car<-data.frame(
  wt=3,hp=100
)
predict(model,newdata=new_car)


data1<-read.csv("https://stats.idre.ucla.edu/stat/data/binary.csv")
data1$rank<-as.factor(data1$rank)
model1<-lm(gpa~gre+rank,data=data1)
summary(model1)
predicted<-predict(model1)
print(head(predicted))
new_stud<-data.frame(
  gre=200,rank=4
)
predict(model1,newdata=new_student)
result<-data.frame(
  Actual<-data1$gpa,
  Predicted<-predicted
)
print(result)