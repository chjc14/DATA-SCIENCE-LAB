# 5(a) Find the correlation matrix

# Load Iris dataset
data(iris)

# Remove Species column
x <- iris[-5]

# Calculate correlation matrix
cm <- cor(x)

# Display correlation matrix
print(cm)