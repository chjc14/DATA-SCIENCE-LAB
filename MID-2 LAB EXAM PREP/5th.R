data(mtcars)

head(mtcars)
str(mtcars)

model<-lm(mpg~hp+wt+disp,data=mtcars)

predicted<-predict(model,newdata=mtcars)

actual<-mtcars$mpg

error<-actual-predicted

mae<-mean(abs(error))
rmse<-sqrt(mean(error^2))

print(predicted)
print(mae)
print(rmse)

new_car<-data.frame(
  hp=110,
  wt=3,
  disp=180
)

predict(model,newdata=new_car)