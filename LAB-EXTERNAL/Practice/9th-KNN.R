#install.packages("class")
library(class)
data(iris)

set.seed(123)
index<-sample(1:150,105)

train<-iris[index,1:4]
test<-iris[-index,1:4]

train_labels<-iris[index,5]
test_labels<-iris[-index,5]

predicted<-knn(train,test,train_labels,k=3)
print(predicted)

conf_matrix<-table(Actual=test_labels,Predicted=predicted)
print(conf_matrix)

accuracy<-mean(predicted==test_labels)*100
print(accuracy)