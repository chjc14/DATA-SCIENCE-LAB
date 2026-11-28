for(i in 1:10){
  if(i>5){
    break
  }
  print(i)
}

for(i in 1:10){
  if(i%%2==0){
    next
  }
  print(i)
}


i<-1
while(i<=10){
  if(i==6){
    break
  }
  print(i)
  i=i+1
}


i<-1
while(i<=10){
  
  if(i==6){
    i=i+1
    next
  }
  
  print(i)
  i=i+1
  
}









