# R script to create a scatter plot and save it to a PDF file with a random name

# Load required libraries (none needed for base R plot)

# Generate random filename for the output PDF
random_number <- sample(10000:99999, 1)
output_filename <- paste0("scatter_plot_", random_number, ".pdf")

# Create some sample data for the scatter plot
set.seed(42)  # For reproducibility
x <- rnorm(100)
y <- rnorm(100)

# Open a PDF device to save the plot
pdf(output_filename)

# Create the scatter plot
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X-axis", 
     ylab = "Y-axis", 
     pch = 19,  # Solid circles
     col = "blue"
)

# Close the PDF device
dev.off()

cat("Scatter plot saved to:", output_filename, "\n")