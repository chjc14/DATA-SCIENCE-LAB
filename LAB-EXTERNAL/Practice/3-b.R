# Install package (RUN ONLY ONCE)
# install.packages("readxl")

library(readxl)

# Read Excel file
data <- read_excel("D:/Data/student.xlsx")

# Display data
print(data)

# Display first six rows
head(data)

# Display sheet names
excel_sheets("D:/Data/student.xlsx")