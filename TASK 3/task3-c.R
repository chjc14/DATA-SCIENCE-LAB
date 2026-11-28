
# Reading XML Dataset in R

library(XML)

# Read XML file
data <- xmlParse(
  "D:/Jishnu/Jishnu 5th SEM/LAB SUBJECTS/DATA SCIENCE LAB/TASK 3/students.xml"
)

# Get student nodes
nodes <- getNodeSet(data, "//student")

# Convert XML data into data frame
students <- xmlToDataFrame(nodes)

# Display data
print(students)