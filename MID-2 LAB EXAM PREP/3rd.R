data(mtcars)

dim(mtcars)
str(mtcars)

cor(mtcars$mpg,mtcars$qsec)
cor(mtcars$mpg,mtcars$drat)

model<-lm(
  mpg~qsec+drat,
  data=mtcars
)

summary(model)

predicted<-predict(model,newdata=mtcars)

actual<-mtcars$mpg
error<-actual-predicted
mae<-mean(abs(error))
rmse<-sqrt(mean(error^2))

print(predicted)
print(mae)
print(rmse)
print(error)


new_car<-data.frame(
  drat=3.5,qsec=18
)
predict(model,newdata=new_car)

