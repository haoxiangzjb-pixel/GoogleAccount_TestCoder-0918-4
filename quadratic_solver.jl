"""
Function to solve quadratic equations of the form ax² + bx + c = 0
Returns a tuple of the two solutions (x₁, x₂)
"""
function solve_quadratic(a::Float64, b::Float64, c::Float64)
    # Calculate discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real solutions
        x1 = (-b + sqrt(discriminant)) / (2*a)
        x2 = (-b - sqrt(discriminant)) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # One real solution
        x = -b / (2*a)
        return (x, x)
    else
        # Complex solutions
        real_part = -b / (2*a)
        imag_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imag_part)
        x2 = complex(real_part, -imag_part)
        return (x1, x2)
    end
end

# Example usage:
println("Example: solving x² - 5x + 6 = 0")
a, b, c = 1.0, -5.0, 6.0
solutions = solve_quadratic(a, b, c)
println("Solutions: x₁ = $(solutions[1]), x₂ = $(solutions[2])")