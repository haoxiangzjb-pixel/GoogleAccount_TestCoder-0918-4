"""
    solve_linear(a, b, c)

Resuelve la ecuación lineal de la forma: a*x + b = c

# Argumentos
- `a`: Coeficiente de x
- `b`: Término independiente izquierdo
- `c`: Término independiente derecho

# Retorna
- El valor de x que satisface la ecuación, o un mensaje de error si no hay solución única.

# Ejemplos
```julia
solve_linear(2, 3, 7)  # Resuelve 2x + 3 = 7, retorna 2.0
solve_linear(0, 5, 5)  # Retorna "Infinitas soluciones"
solve_linear(0, 5, 3)  # Retorna "No tiene solución"
```
"""
function solve_linear(a::Real, b::Real, c::Real)
    if a == 0
        if b == c
            return "Infinitas soluciones"
        else
            return "No tiene solución"
        end
    end
    
    x = (c - b) / a
    return x
end

# Exportar la función
export solve_linear
