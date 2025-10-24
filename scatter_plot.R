# Script to create a scatter plot and save it to a file

# Generate random data
set.seed(123)  # for reproducibility
x <- rnorm(100)
y <- rnorm(100)

# Create the scatter plot
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X values", 
     ylab = "Y values", 
     pch = 19,  # solid circles
     col = "blue")

# Save the plot to a file
png("3VXHNcW7BP.png", width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X values", 
     ylab = "Y values", 
     pch = 16, 
     col = "blue",
     cex = 0.8)
grid()
dev.off()

cat("Scatter plot saved to 3VXHNcW7BP.png\n")