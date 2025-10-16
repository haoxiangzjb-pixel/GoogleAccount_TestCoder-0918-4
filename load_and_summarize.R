# R script to load a CSV file and print summary statistics

# Load required library (base R has read.csv, but let's use a more robust approach)
# Load CSV file - you'll need to specify the path to your CSV file
# For example: data <- read.csv("your_file.csv")

# Here's a function that takes a file path as input
load_and_summarize <- function(file_path) {
  # Load the CSV file
  data <- read.csv(file_path, header = TRUE, stringsAsFactors = FALSE)
  
  cat("Summary Statistics for:", file_path, "\n")
  cat(rep("=", nchar(paste("Summary Statistics for:", file_path))), "\n", sep="")
  
  # Print basic structure of the data
  cat("\nData Structure:\n")
  str(data)
  
  # Print summary statistics
  cat("\nSummary Statistics:\n")
  print(summary(data))
  
  # Print dimensions
  cat("\nData Dimensions (rows x columns):\n")
  cat("Rows:", nrow(data), "\n")
  cat("Columns:", ncol(data), "\n")
  
  # Print first few rows
  cat("\nFirst 6 rows:\n")
  print(head(data))
  
  return(data)
}

# Example usage (uncomment and modify the path as needed):
# my_data <- load_and_summarize("your_file.csv")