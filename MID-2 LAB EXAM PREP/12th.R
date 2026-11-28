student<-data.frame(
  hours<-c(1,2,3,4,5,6),
  marks<-c(25,40,45,60,75,80)
)

head(student)
str(student)

model<-lm(marks~hours,data=student)

predicted<-predict(model,newdata=student)

actual<-student$marks

error<-actual-predicted

print(predicted)

rmse<-sqrt(mean(error^2))
mae<-mean(abs(error))

print(mae)
print(rmse)

new_student<-data.frame(
  hours=9
)

predict(model,newdata=new_student)