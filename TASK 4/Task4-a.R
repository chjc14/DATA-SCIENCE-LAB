# 4(a) Find the data distributions using a box and scatter plot

# Load Iris dataset
data(iris)

# Display the dataset
print(iris)


# Box plot for Sepal Length
boxplot(iris$Sepal.Length,
        col = "blue",
        main = "Box Plot of Sepal Length",
        ylab = "Sepal Length")

# Box plot for Petal Length
boxplot(iris$Petal.Length,
        col = "gold",
        main = "Box Plot of Petal Length",
        ylab = "Petal Length")

# Box plot for Petal Width
boxplot(iris$Petal.Width,
        col = "orange",
        main = "Box Plot of Petal Width",
        ylab = "Petal Width")

# Scatter plot: Sepal Length vs Sepal Width
plot(iris$Sepal.Length, iris$Sepal.Width,
     xlab = "Sepal Length",
     ylab = "Sepal Width",
     main = "Scatter Plot: Sepal Length vs Sepal Width",
     col = "blue",
     pch = 19)

# Scatter plot: Petal Length vs Petal Width
plot(iris$Petal.Length, iris$Petal.Width,
     xlab = "Petal Length",
     ylab = "Petal Width",
     main = "Scatter Plot: Petal Length vs Petal Width",
     col = "red",
     pch = 19)