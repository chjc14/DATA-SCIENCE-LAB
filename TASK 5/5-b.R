install.packages("corrplot")
# 5(b) Plot the correlation plot

# Load Iris dataset
data(iris)

# Remove Species column
x <- iris[-5] 

# Calculate correlation matrix
cm <- cor(x)

# Load corrplot package
library(corrplot)

# Plot correlation matrix
corrplot(cm, method = "color")
corrplot(cm, method = "number")
corrplot(cm, method = "pie")

