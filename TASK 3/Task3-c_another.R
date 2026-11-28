# Experiment 3(c)
# Reading XML Dataset from Web

# Load XML package
library(XML)

# XML file URL
url <- "https://raw.githubusercontent.com/GitBenjamin/Some-test-file/main/example.xml"

# Read XML file from web
data <- xmlParse(url)

# Display XML data
print(data)

# Get node elements
nodes <- getNodeSet(data, "//node")

# Convert XML nodes to data frame
node_data <- xmlToDataFrame(nodes)

# Display data frame
print(node_data)