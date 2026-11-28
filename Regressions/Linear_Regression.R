# =========================================
# SINGLE LINEAR REGRESSION
# =========================================

# 1. Data Collection
df <- read.csv("D:/Jishnu/Jishnu 5th SEM/LAB SUBJECTS/DATA SCIENCE LAB/Housing.csv")

# Check size of dataset
dim(df)

# Display column names
colnames(df)

# Display first 3 records
head(df, 3)

# 2. Data Cleaning
# Check for missing values
print(sum(is.na(df)))

# 3. Feature Engineering / Encoding
df$mainroad <- as.numeric(factor(df$mainroad))
df$guestroom <- as.numeric(factor(df$guestroom))
df$basement <- as.numeric(factor(df$basement))
df$hotwaterheating <- as.numeric(factor(df$hotwaterheating))
df$airconditioning <- as.numeric(factor(df$airconditioning))
df$prefarea <- as.numeric(factor(df$prefarea))
df$furnishingstatus <- as.numeric(factor(df$furnishingstatus))

# Display modified data
head(df, 3)

# 4. EDA
summary(df)

# 5. Model Creation
lr <- lm(price ~ area, data = df)

# Display model summary
summary(lr)

# 6. Prediction using new data
test_data <- data.frame(
  area = c(44556, 56789)
)

print(test_data)

prd_value <- predict(lr, newdata = test_data)

print(prd_value)

# 7. Model Evaluation

# Actual values
actual <- df$price

# Predicted values for existing data
predicted <- predict(lr, newdata = df)

# Mean Squared Error
mse <- mean((actual - predicted)^2)
print(mse)

# Root Mean Squared Error
rmse <- sqrt(mse)
print(rmse)

# Mean Absolute Error
mae <- mean(abs(actual - predicted))
print(mae)

# R-squared
r_squared <- summary(lr)$r.squared
print(r_squared)