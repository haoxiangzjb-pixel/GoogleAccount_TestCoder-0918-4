# R script to load a CSV file and print summary statistics

# Load the CSV file
# Replace 'your_file.csv' with the actual path to your CSV file
data <- read.csv("your_file.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Print additional information about the dataset
print("Dataset structure:")
str(data)

print("First few rows:")
head(data)

print("Dimensions of the dataset:")
dim(data)