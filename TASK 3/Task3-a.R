# sample dataset
student <- data.frame(
  Name = c("Jishnu", "Rahul", "Anu", "Kiran", "Ravi"),
  Marks = c(85, 78, 92, 67, 88),
  Age = c(20, 21, 20, 22, 21)
)

# Write data to CSV file
write.csv(student,
          "D:/Jishnu/Jishnu 5th SEM/LAB SUBJECTS/DATA SCIENCE LAB/TASK 3/students.csv",
          row.names = FALSE)

# Write data to TXT file
write.table(student,
            "D:/Jishnu/Jishnu 5th SEM/LAB SUBJECTS/DATA SCIENCE LAB/TASK 3/students.txt",
            row.names = FALSE)

# Read CSV file from disk
csv_data <- read.csv(
  "D:/Jishnu/Jishnu 5th SEM/LAB SUBJECTS/DATA SCIENCE LAB/TASK 3/students.csv"
)

print("CSV data:")
print(csv_data)

# Read TXT file from disk
txt_data <- read.table(
  "D:/Jishnu/Jishnu 5th SEM/LAB SUBJECTS/DATA SCIENCE LAB/TASK 3/students.txt",
  header = TRUE
)

print("TXT data:")
print(txt_data)

# Read CSV file from web
csv_url <- "https://raw.githubusercontent.com/mwaskom/seaborn-data/master/iris.csv"

web_csv <- read.csv(csv_url)

print("CSV data from web:")
print(head(web_csv))

# Write web data to CSV file
write.csv(
  web_csv,
  "D:/Jishnu/Jishnu 5th SEM/LAB SUBJECTS/DATA SCIENCE LAB/TASK 3/iris_from_web.csv",
  row.names = FALSE
)

# Read TXT data from web
txt_url <- "https://raw.githubusercontent.com/mwaskom/seaborn-data/master/iris.csv"

web_txt <- read.table(
  txt_url,
  header = TRUE,
  sep = ","
)

print("TXT data from web:")
print(head(web_txt))

# Write web data to TXT file
write.table(
  web_txt,
  "D:/Jishnu/Jishnu 5th SEM/LAB SUBJECTS/DATA SCIENCE LAB/TASK 3/iris_from_web.txt",
  row.names = FALSE
)