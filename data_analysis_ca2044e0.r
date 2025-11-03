# R script to load CSV file and print summary statistics

# Load the CSV file
# Note: You'll need to specify the correct path to your CSV file
csv_file <- "data.csv"  # Change this to your CSV file path
data <- read.csv(csv_file)

# Print basic summary statistics
cat("Summary Statistics:\n")
print(summary(data))

# Print structure of the data
cat("\nData Structure:\n")
str(data)

# Print dimensions of the data
cat("\nDimensions of the data (rows, columns):\n")
print(dim(data))

# Print column names
cat("\nColumn Names:\n")
print(names(data))

# If the dataset is numeric, also print additional statistics
if(is.numeric(data)) {
  cat("\nAdditional Statistics for Numeric Data:\n")
  print(sapply(data, function(x) c(
    Mean = mean(x, na.rm = TRUE),
    Median = median(x, na.rm = TRUE),
    SD = sd(x, na.rm = TRUE),
    Min = min(x, na.rm = TRUE),
    Max = max(x, na.rm = TRUE)
  )))
}