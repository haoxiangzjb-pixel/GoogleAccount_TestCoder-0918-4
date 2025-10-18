# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: Replace "data.csv" with the path to your actual CSV file
data <- read.csv("data.csv")

# Print the first few rows of the dataset
print("First 6 rows of the dataset:")
print(head(data))

# Print summary statistics for all columns
print("Summary statistics:")
print(summary(data))

# Print the structure of the dataset
print("Dataset structure:")
print(str(data))

# Print dimensions of the dataset
print(paste("Dataset dimensions:", dim(data)[1], "rows and", dim(data)[2], "columns"))

# Print column names
print("Column names:")
print(colnames(data))