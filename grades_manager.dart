import 'dart:io';
import 'dart:math';
import 'dart:convert';

void main() async {
  // Creamos un Map para almacenar calificaciones
  Map<String, double> calificaciones = {
    'Matemáticas': 85.5,
    'Ciencias': 92.0,
    'Historia': 78.5,
    'Literatura': 88.0,
    'Arte': 95.5,
  };

  print('Calificaciones almacenadas:');
  calificaciones.forEach((materia, calificacion) {
    print('$materia: $calificacion');
  });

  // Generamos un nombre de archivo aleatorio
  String nombreArchivo = generarNombreAleatorio();

  // Guardamos el Map en un archivo JSON
  await guardarCalificacionesEnArchivo(calificaciones, nombreArchivo);

  print('\nCalificaciones guardadas en el archivo: $nombreArchivo');
}

String generarNombreAleatorio() {
  var random = Random();
  String letras = 'abcdefghijklmnopqrstuvwxyz';
  String numeros = '0123456789';
  String caracteres = letras + numeros;

  String nombre = 'calificaciones_';
  for (int i = 0; i < 8; i++) {
    nombre += caracteres[random.nextInt(caracteres.length)];
  }
  nombre += '.json';

  return nombre;
}

Future<void> guardarCalificacionesEnArchivo(Map<String, dynamic> datos, String nombreArchivo) async {
  String jsonString = jsonEncode(datos);
  File archivo = File(nombreArchivo);
  await archivo.writeAsString(jsonString);
}