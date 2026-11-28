cars<-data.frame(
  age=c(1,2,3,3,4,5),
  mileage=c(2000,3000,4000,5000,5500,6200),
  price=c(900,700,600,650,400,200)
)

head(cars)
str(cars)

model<-lm(price~mileage+age,data=cars)

predicted<-predict(model,newdata=cars)

actual<-cars$price

error<-actual-predicted

rmse<-sqrt(mean(error^2))
mae<-mean(abs(error))

print(predicted)
print(rmse)
print(mae)

new_car<-data.frame(
  age=5,
  mileage=6000
)

predict(model,new_car)