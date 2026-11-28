# Data frame in R

# Create data frame
student <- data.frame(
  Name = c("Ravi", "Anu", "Arun"),
  Age = c(20, 21, 20),
  Marks = c(85, 90, 78)
)

# Display data frame
print(student)

# Access columns
print(student$Name)
print(student$Marks)

# Access an element
print(student[1, 2])

# Access first row
print(student[1, ])

# Access second column
print(student[, 2])

# Access multiple rows
print(student[c(1, 3), ])

# Find dimensions
print(dim(student))

# Find column names
print(names(student))