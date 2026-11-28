# 4(c) Plot histogram, bar chart and pie chart

# Load Iris dataset
data(iris)

# Display dataset
print(iris)

# Histogram of Sepal Length
hist(iris$Sepal.Length,
     col = "green",
     main = "Histogram of Sepal Length",
     xlab = "Sepal Length",
     ylab = "Frequency",
     border = "red")

# Count each species
species_count <- table(iris$Species)

# Bar chart of Species
barplot(species_count,
        col = "orange",
        main = "Bar Chart of Iris Species",
        xlab = "Species",
        ylab = "Number of Flowers")

# Pie chart of Species
pie(species_count,
    col = c("red", "gold", "blue"),
    main = "Pie Chart of Iris Species"))
