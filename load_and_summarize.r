# Load a CSV file and print summary statistics
# Assumes the CSV file path is provided as an argument or hardcoded

# Example: Load CSV file
# Replace 'your_file.csv' with the actual file path
file_path <- "your_file.csv"

# Load the data
data <- read.csv(file_path)

# Print summary statistics
print(summary(data))