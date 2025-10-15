# Load required library (not strictly necessary for base R plot, but good practice if using ggplot2)
# library(ggplot2) 

# Generate random data
set.seed(42)  # For reproducible results, optional
n_points <- 100
x_values <- rnorm(n_points)
y_values <- rnorm(n_points)

# Create a scatter plot
plot(x_values, y_values, 
     main = "Scatter Plot of Random Data", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19, # Solid circles
     col = "blue"
)

# Generate a random filename
random_filename <- paste0("scatter_plot_", sample(10000:99999, 1), ".png")

# Save the plot to the file
png(filename = random_filename, width = 800, height = 600)
plot(x_values, y_values, 
     main = "Scatter Plot of Random Data", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,
     col = "blue"
)
dev.off()

cat("Scatter plot saved to:", random_filename, "\n")