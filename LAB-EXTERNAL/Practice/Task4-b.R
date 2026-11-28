# 4(b) Find the outliers using a plot

# Load Iris dataset
data(iris)

# Box plot for Sepal Length
boxplot(iris$Sepal.Length,
        col = "orange",
        main = "Outliers in Sepal Length",
        ylab = "Sepal Length")

# Find outliers
outliers <- boxplot.stats(iris$Sepal.Length)$out

print("Outliers in Sepal Length:")
print(outliers)


# Box plot for Sepal Width
boxplot(iris$Sepal.Width,
        col = "green",
        main = "Outliers in Sepal Width",
        ylab = "Sepal Width")

# Find outliers
outliers <- boxplot.stats(iris$Sepal.Width)$out

print("Outliers in Sepal Width:")
print(outliers)


# Box plot for Petal Length
boxplot(iris$Petal.Length,
        col = "blue",
        main = "Outliers in Petal Length",
        ylab = "Petal Length")

# Find outliers
outliers <- boxplot.stats(iris$Petal.Length)$out

print("Outliers in Petal Length:")
print(outliers)


# Box plot for Petal Width
boxplot(iris$Petal.Width,
        col = "gold",
        main = "Outliers in Petal Width",
        ylab = "Petal Width")

# Find outliers
outliers <- boxplot.stats(iris$Petal.Width)$out

print("Outliers in Petal Width:")
print(outliers)