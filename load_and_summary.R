# Load CSV file and print summary statistics

# Load the CSV file
# Replace 'your_file.csv' with the path to your actual CSV file
data <- read.csv("your_file.csv")

# Print summary statistics
print("Summary Statistics:")
print(summary(data))

# Optional: Print the structure of the data
print("Data Structure:")
print(str(data))

# Optional: Print first few rows
print("First 6 rows:")
print(head(data))