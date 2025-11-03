// Define some variables for interpolation
def name = "Groovy"
def date = new Date()
def randomValue = Math.random()

// Create an interpolated string (GString)
def interpolatedString = """
This is an interpolated string in ${name}.
Current date and time: ${date}.
Random value: ${randomValue}.
"""

// Generate a random filename
def randomFilename = "random_file_${System.currentTimeMillis()}.txt"

// Write the interpolated string to the randomly named file
new File(randomFilename).withWriter('utf-8') { writer ->
    writer.writeLine(interpolatedString)
}

println "Interpolated string written to file: ${randomFilename}"