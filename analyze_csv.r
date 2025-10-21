# R script to load a CSV file and print summary statistics

# Load required library (if needed for advanced operations)
# library(readr)  # Alternative CSV loading library

# Function to load CSV and print summary statistics
analyze_csv <- function(file_path) {
  # Load the CSV file
  data <- read.csv(file_path, header = TRUE, stringsAsFactors = FALSE)
  
  cat("Summary Statistics for:", file_path, "\n")
  cat("========================================\n")
  
  # Print basic structure of the data
  cat("Data Structure:\n")
  str(data)
  
  cat("\nDimensions (rows x columns):", nrow(data), "x", ncol(data), "\n")
  
  # Print summary statistics
  cat("\nSummary Statistics:\n")
  print(summary(data))
  
  # Print column names
  cat("\nColumn Names:\n")
  print(names(data))
  
  # Print first few rows
  cat("\nFirst 6 rows:\n")
  print(head(data))
  
  # If there are numeric columns, calculate additional statistics
  numeric_cols <- sapply(data, is.numeric)
  if(any(numeric_cols)) {
    cat("\nAdditional Statistics for Numeric Columns:\n")
    numeric_data <- data[numeric_cols]
    
    # Calculate means
    cat("Means:\n")
    print(sapply(numeric_data, mean, na.rm = TRUE))
    
    # Calculate standard deviations
    cat("Standard Deviations:\n")
    print(sapply(numeric_data, sd, na.rm = TRUE))
    
    # Calculate medians
    cat("Medians:\n")
    print(sapply(numeric_data, median, na.rm = TRUE))
  }
  
  return(data)
}

# Example usage (uncomment and modify the file path as needed):
# my_data <- analyze_csv("your_file.csv")