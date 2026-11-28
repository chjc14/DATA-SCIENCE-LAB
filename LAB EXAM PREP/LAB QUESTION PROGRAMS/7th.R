m1<-matrix(
  c(2,4,6,8,1,3,5,7,9),
  nrow=3,
  ncol=3,
  byrow=TRUE
)

print(m1)

print(m1[1,3])
print(m1[2,1])

print(m1[1,])
print(m1[,2])

m1[1,2]<-14

print(m1)

print(dim(m1))
