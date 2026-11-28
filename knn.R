
# Install required package (if not already installed)
install.packages("class")
# Load library
library(class)
# Step 1: Create dataset
data <- data.frame(
  Name = c('Ajay', 'Mark', 'Sara', 'Zaira', 'Sachin', 'Rahul', 'Pooja', 'Smith', 'Laxmi', 'Michael'),
  Age = c(32, 40, 16, 34, 34, 40, 20, 15, 55, 15),
  Gender = c(0, 0, 1, 1, 0, 0, 1, 0, 1, 0),   # 0 = Male, 1 = Female
  Sport = c('Football', 'Neither', 'Cricket', 'Cricket', 'Neither', 
            'Cricket', 'Neither', 'Cricket', 'Football', 'Football')
)
# Step 2: Prepare the test point
test_point <- data.frame(Age = 5, Gender = 1)   # new person: Age 5, Female

# Step 3: Select features (Age, Gender) and target (Sport)
train_features <- data[, c('Age', 'Gender')]
train_labels <- data$Sport
# Step 4: Perform KNN classification
predicted_label <- knn(train = train_features, 
                       test = test_point, 
                       cl = train_labels, 
                       k = 5)   # using k = 3 nearest neighbors
# Step 5: Display the predicted result
print(paste("The predicted sport for the test point is:", predicted_label))
