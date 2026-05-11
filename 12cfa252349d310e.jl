"""
Función para resolver una ecuación lineal de la forma ax + b = c

Parámetros:
    a::Float64 - coeficiente de x
    b::Float64 - término independiente izquierdo
    c::Float64 - término independiente derecho

Retorna:
    Float64 - solución de la ecuación, o lanza un error si a = 0
"""
function resolver_ecuacion_lineal(a::Float64, b::Float64, c::Float64)::Float64
    if a == 0
        if b == c
            error("La ecuación tiene infinitas soluciones (0x + b = b)")
        else
            error("La ecuación no tiene solución (0x + b = c, donde b ≠ c)")
        end
    end
    return (c - b) / a
end

# Ejemplo de uso:
# resolver_ecuacion_lineal(2.0, 3.0, 11.0)  # Resuelve 2x + 3 = 11, retorna 4.0
