# Load a CSV file and print summary statistics

# Load the CSV file
# Note: Replace 'your_file.csv' with the actual path to your CSV file
data <- read.csv("your_file.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Additional statistics
print("Structure of the data:")
str(data)

print("Dimensions of the data:")
print(dim(data))

# If you want to see the first few rows
print("First 6 rows:")
head(data)

# If you want to see the column names
print("Column names:")
print(names(data))