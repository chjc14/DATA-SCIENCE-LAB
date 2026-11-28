idly<-iris
head(idly)
model<-aov(Sepal.Length ~ Species,data=idly)
summary(model)
boxplot(
  Sepal.Length ~ Species,data=iris
)

