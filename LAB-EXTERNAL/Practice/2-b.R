#create student dataframe
students<-data.frame(
  name=c("Jishnu","Lahari","Pranavi","Akshay"),
  marks=c(94,87,88,78),
  age=c(19,19,20,21),
  rollno=c(1,2,3,4)
)

#display the original dataset
print(students)

#find students whose marks are greater than 87
result<-subset(students,marks>87)

#display result
print(result)