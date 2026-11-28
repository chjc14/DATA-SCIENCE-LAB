
# Reading Excel Data Sheet in R

# Install package if required
# install.packages("readxl")

library(readxl)

# Read Excel file
data <- read_excel(
  "D:/Jishnu/Jishnu 5th SEM/LAB SUBJECTS/DATA SCIENCE LAB/TASK 3/students.xlsx"
)

# Display data
print(data)