data(mtcars)

cor(mtcars$mpg,mtcars$hp)
cor(mtcars$mpg,mtcars$wt)

model<-lm(mpg~wt+hp,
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

new_car<-data.frame(
  hp=110,wt=3
)
predict(model,newdata=new_car)