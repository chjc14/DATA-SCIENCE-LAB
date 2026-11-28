#Question 1(b): Correlation Plot using Iris Dataset

#To visualize the correlation between numerical variables of 
#the Iris dataset using the corrplot package in R.

install.packages("corrplot")
library(corrplot)
data<-iris
x<-data[-5]
cm<-cor(x)
corrplot(cm,method="pie")
corrplot(cm,method="number")
corrplot(cm,method="color")