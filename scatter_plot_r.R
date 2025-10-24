# Script to create a scatter plot and save it to a file with a random name

# Generate random data
set.seed(123)  # for reproducibility
x <- rnorm(100)
y <- rnorm(100)

# Function to generate random filename
generate_random_filename <- function() {
  random_string <- paste(sample(c(letters, 0:9), 10, replace = TRUE), collapse = "")
  return(paste0(random_string, ".png"))
}

# Generate random filename
filename <- generate_random_filename()

# Create the scatter plot and save to the file
png(filename, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X values", 
     ylab = "Y values", 
     pch = 19,  # solid circles
     col = "blue")
dev.off()

print(paste("Scatter plot saved to", filename))