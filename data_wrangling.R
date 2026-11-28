
# Install packages (run only once)
install.packages("dplyr")
install.packages("tidyr")

# Load libraries
library(dplyr)
library(tidyr)

# Create a sample data frame
data <- data.frame(
  Name = c("Alice", NA, "Charlie", "David", "Eve"),
  Age = c(25, 30, 22, 35, 28),
  City = c("New York", "London", "New York", "Paris", "London"),
  Salary = c(50000, 60000, NA, 70000, 55000)
)

# Check missing values
is.na(data)

# Replace missing values
my_replaced <- replace_na(data, list(Name = "XXX", Salary = -99999))

print("After replacing the NA values")
print(my_replaced)

# 1. Filter individuals from New York
filtered_data <- data %>%
  filter(City == "New York")

print("Filtered Data:")
print(filtered_data)

# 2. Select Name and Age columns
selected_data <- data %>%
  select(Name, Age)

print("Selected Data:")
print(selected_data)

# 3. Create a Bonus column
mutated_data <- data %>%
  mutate(Bonus = Salary * 0.10)

print("Mutated Data:")
print(mutated_data)

# 4. Arrange data by Age in ascending order
arranged_data <- data %>%
  arrange(Age)

print("Arranged Data in ascending order of Age:")
print(arranged_data)

# Arrange data by Salary in descending order
arranged_salary <- data %>%
  arrange(desc(Salary))

print("Arranged Data in descending order of Salary:")
print(arranged_salary)

# 5. Group by City and calculate average Salary
summarized_data <- data %>%
  group_by(City) %>%
  summarize(Average_Salary = mean(Salary))

print("Summarized Data:")
print(summarized_data)
