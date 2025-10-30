#!/usr/bin/env ruby

# Crear un hash con información de contacto
contacto = {
  nombre: "Juan Pérez",
  telefono: "555-1234",
  email: "juan.perez@example.com",
  direccion: "Calle Falsa 123"
}

# Generar un nombre de archivo aleatorio
nombre_archivo = "contacto_#{Time.now.to_i}_#{rand(1000)}.txt"

# Guardar el hash en el archivo
File.open(nombre_archivo, 'w') do |f|
  f.puts contacto
end

puts "Información de contacto guardada en: #{nombre_archivo}"