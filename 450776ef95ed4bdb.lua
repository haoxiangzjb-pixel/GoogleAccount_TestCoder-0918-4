-- Función para calcular el volumen de una esfera
-- V = (4/3) * π * r³

function calcularVolumenEsfera(radio)
    local pi = math.pi
    local volumen = (4/3) * pi * (radio ^ 3)
    return volumen
end

-- Ejemplo de uso
local radio = 5
local volumen = calcularVolumenEsfera(radio)
print("El volumen de una esfera con radio " .. radio .. " es: " .. volumen)
