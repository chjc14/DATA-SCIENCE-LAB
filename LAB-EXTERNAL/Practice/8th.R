umbrella<-data.frame(
  rainfall_cm=c(1,2,4,6,7,8),
  umbrella_sold=c(7,14,30,40,45,50)
)

head(umbrella)
str(umbrella)

model<-lm(umbrella_sold~rainfall_cm,data=umbrella)

predicted<-predict(model,newdata=umbrella)
print(predicted)

actual<-umbrella$umbrella_sold

error<-actual-predicted
mae<-mean(abs(error))
rmse<-sqrt(mean(error^2))

print(mae)
print(rmse)

new_data<-data.frame(
  rainfall_cm=8
)

predict(model,new_data)