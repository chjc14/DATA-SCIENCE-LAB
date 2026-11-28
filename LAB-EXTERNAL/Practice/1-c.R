#creating objects
a<-20
b<-10

#perform calculator operations
add<-a+b
sub<-a-b
mul<-a*b
div<-a/b

#printing results
print(add)
print(sub)
print(mul)
print(div)

#saving r objects to specific location
save(a,b,add,sub,mul,div,
     file="D:/Jishnu/Jishnu 5th SEM/LAB SUBJECTS/DATA SCIENCE LAB/LAB-EXTERNAL.RData")

load("D:/Jishnu/Jishnu 5th SEM/LAB SUBJECTS/DATA SCIENCE LAB/LAB-EXTERNAL.RData")
print(add)
print(sub)