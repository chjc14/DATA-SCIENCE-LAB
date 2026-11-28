# Different methods of creating vectors


  # 1. using c()

  v1<-c("Jishnu","Pragg","Arjun","Ekalavya")
  print(v1)
  
  
  # 2. using :
  
  v2<-1:6
  print(v2)
  
  
  # 3. using seq()
  
  v3<-seq(1,10)
  v4<-seq(1,10,by=2)
  print(v3)
  print(v4)
  
  
  # 4. using rep()
  
  v5<-rep(5,times=4)
  v6<-rep(c(1,2,3),each=2)
  v7<-rep(c(1,2),times=2)
  
  print(v5)
  print(v6)
  print(v7)
  
  
  # 5. using vector()
  
  v8<-vector("numeric",5)
  print(v8)