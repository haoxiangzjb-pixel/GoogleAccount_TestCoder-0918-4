# Función para resolver una ecuación lineal de la forma ax + b = 0
function solve_linear(a, b)
    if a == 0
        if b == 0
            return "La ecuación tiene infinitas soluciones (cualquier x es solución)"
        else
            return "La ecuación no tiene solución"
        end
    else
        return -b / a
    end
end

# Ejemplo de uso
println("Ejemplo: resolver 2x + 6 = 0")
resultado = solve_linear(2, 6)
println("x = ", resultado)

println("\nEjemplo: resolver 3x - 9 = 0")
resultado2 = solve_linear(3, -9)
println("x = ", resultado2)