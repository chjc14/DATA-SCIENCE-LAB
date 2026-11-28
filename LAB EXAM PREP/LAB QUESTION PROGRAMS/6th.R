# Lists in R

# Create a list
student <- list(
  name = "Ravi",
  age = 21,
  marks = c(80, 90, 85),
  passed = TRUE
)

# Display list
print(student)

# Access elements
print(student[1])
print(student[[1]])
print(student$name)
print(student$marks)

# Access an element inside marks
print(student$marks[1])

# Modify an element
student$age <- 22
print(student)

# Add a new element
student$city <- "Hyderabad"
print(student)

# Remove an element
student$city <- NULL
print(student)
