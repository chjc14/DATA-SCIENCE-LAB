# Reading CSV from disk
data1 <- read.csv("D:/Data/student.csv")
print(data1)

# Reading TXT from disk
data2 <- read.table("D:/Data/student.txt", header = TRUE)
print(data2)

# Reading CSV from web
url <- "https://raw.githubusercontent.com/mwaskom/seaborn-data/master/iris.csv"
data3 <- read.csv(url)
print(head(data3))

# Reading TXT from web
url2 <- "https://www.w3.org/TR/PNG/iso_8859-1.txt"
data4 <- readLines(url2)
print(head(data4))

# Writing data to disk
write.csv(data3, "D:/Data/output.csv", row.names = FALSE)
write.table(data3, "D:/Data/output.txt", row.names = FALSE)

print("Files written successfully")