# R script to generate a scatter plot and save to a file with random name

# Generate random data for the scatter plot
set.seed(Sys.time())  # For reproducible random results per execution
n <- 50
x <- rnorm(n)
y <- rnorm(n)

# Generate a random filename for the plot
plot_basename <- paste(sample(c(letters, LETTERS, 0:9), 10, replace = TRUE), collapse = "")
plot_filename <- paste0(plot_basename, ".png")

# Create the scatter plot
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X values", 
     ylab = "Y values",
     pch = 19,  # Solid circles
     col = "blue")

# Save the plot to the file with random name
png(plot_filename, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X values", 
     ylab = "Y values",
     pch = 19,  # Solid circles
     col = "blue")
dev.off()

cat("Scatter plot saved to:", plot_filename, "\n")