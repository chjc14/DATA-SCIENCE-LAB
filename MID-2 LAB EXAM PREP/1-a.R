#Question 1(a): Correlation Matrix using Iris Dataset

#To calculate the correlation matrix for the numerical 
#variables of the Iris dataset using R programming.


data<-iris
print(head(data))
x<-data[-5]
cm<-cor(x)
print(cm)