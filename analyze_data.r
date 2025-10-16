# Load CSV file and print summary statistics

# Read the CSV file
data <- read.csv("your_file.csv")

# Print summary statistics
print(summary(data))

# Additional useful statistics
print(paste("Number of rows:", nrow(data)))
print(paste("Number of columns:", ncol(data)))
print("Column names:")
print(names(data))