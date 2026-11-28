
# =========================================
# K-MEANS CLUSTERING
# =========================================

# Load dataset
df <- iris

# Display first 6 rows
head(df)

# Load required package
install.packages("cluster")  # Run once
library(cluster)

# =========================================
# K = 3 CLUSTERS
# =========================================

set.seed(101)

iriscluster <- kmeans(df[, 1:4], centers = 3, nstart = 25)

# Display model
iriscluster

# Display cluster sizes
iriscluster$size

# Compare clusters with actual species
table(iriscluster$cluster, df$Species)

# Cluster plot
clusplot(df[, 1:4], iriscluster$cluster,
         color = TRUE, shade = FALSE,
         labels = 0, lines = 0)

# =========================================
# K = 4 CLUSTERS
# =========================================

iriscluster <- kmeans(df[, 1:4], centers = 4, nstart = 25)

# Display model
iriscluster

# Compare clusters with species
table(iriscluster$cluster, df$Species)

# Cluster plot
clusplot(df[, 1:4], iriscluster$cluster,
         color = TRUE, shade = TRUE,
         labels = 0, lines = 0)

# =========================================
# K = 5 CLUSTERS
# =========================================

iriscluster <- kmeans(df[, 1:4], centers = 5, nstart = 25)

# Display model
iriscluster

# Compare clusters with species
table(iriscluster$cluster, df$Species)

# Cluster plot
clusplot(df[, 1:4], iriscluster$cluster,
         color = TRUE, shade = FALSE,
         labels = 5, lines = 0)

# Display cluster information
iriscluster$cluster
iriscluster$centers
iriscluster$totss
iriscluster$size
iriscluster$iter
