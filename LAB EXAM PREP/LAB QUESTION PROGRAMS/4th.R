# Vectors

  # vector creation

  v1<-c(10,20,30,40)
  
  #display vector
  
  print(v1)
  
  #access elements
  
  print(v1[1])
  print(v1[2])
  
  #Access multiple elements
  
  print(v1[c(1,3)])
  
  #access a range
  
  print(v1[1:3])
  
  #exclude an element
  
  print(v1[-2])
  
  #modify an element
  
  v1[1]<-14
  print(v1)
  
  #length of vector
  
  print(length(v1))
  
  