house<-data.frame(
  area<-c(1000,1200,1400,1600,2000,3000),
  bedrooms<-c(2,2,3,3,4,5),
  bathrooms<-c(1,1,2,2,3,3),
  price<-c(25,30,40,45,70,90)
)

head(house,4)
str(house)

model<-lm(price~bedrooms+bathrooms+area, data=house)

predicted<-predict(model,newdata=house)

actual<-house$price

error<-actual-predicted

rmse<-sqrt(mean(error^2))
mae<-mean(abs(error))

print(predicted)
print(rmse)
print(mae)

new_house<-data.frame(
  bedrooms=5,
  bathrooms=4,
  area=3800
)

predict(model,newdata=new_house)