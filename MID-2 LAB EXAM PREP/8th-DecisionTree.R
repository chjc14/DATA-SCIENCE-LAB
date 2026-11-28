#install.packages("rpart")
#install.packages("rpart.plot")

library(rpart)
library(rpart.plot)

students<-data.frame(
  hours<-c(1,2,3,4,5,6,7,8,9,10,11,12,13,14,1,1,2,3,3,4,5),
  attendance<-c(30,40,50,70,80,90,50,50,76,89,45,23,23,12,45,78,90,12,13,76,99),
  result<-factor(c("F","F","F","P","P","P","F","F","F","P","P","P","F","F","F","P","P","P","P","P","P"))
)

model<-rpart(result~hours+attendance,
             data=students,
             method="class")

predicted<-predict(model,newdata=students,type="class")
print(predicted)

actual<-students$result

conf_matrix<-table(Actual=actual,Predicted=predicted)
print(conf_matrix)

accuracy<-mean(actual==predicted)*100
print(accuracy)

new_student<-data.frame(
  hours=100,
  attendance=98
)

predict(model,newdata=new_student,type="class")
