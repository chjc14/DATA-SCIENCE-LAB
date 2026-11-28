#install.packages("foreign")
#install.packages("MASS")

library(foreign)
library(MASS)

url<-"https://stats.idre.ucla.edu/stat/data/binary.csv"
df<-read.csv(url)

df$rank<-factor(df$rank)

model<-glm(
  admit~gre+gpa+rank,
  data=df,
  family=binomial
)

null_model<-glm(
  admit~1,
  data=df,
  family=binomial
)

anova(null_model,model,test="Chisq")

prob<-predict(model,newdata=df,type="response")

predicted<-ifelse(prob>=0.5,1,0)

actual<-df$admit

conf_matrix<-table(Actual=actual,Predicted=predicted)
print(conf_matrix)

accuracy<-mean(actual==predicted)*100
print(accuracy)

#predict admission for new student

new_student<-data.frame(
  gre=650,gpa=3.7,rank=factor(2,levels=levels(df$rank))
)
new_prob<-predict(model,newdata=new_student,type="response")
print(new_prob)