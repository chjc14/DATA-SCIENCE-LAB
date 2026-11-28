install.packages("XML")

library(xml)
data<-xmlParse("D:/data/student.xml")
print(data)
names<-getNodeSet(data,"//name")