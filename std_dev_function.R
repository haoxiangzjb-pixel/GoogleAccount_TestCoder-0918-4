# Función para calcular la desviación estándar
calcular_desviacion_estandar <- function(datos) {
  if (!is.numeric(datos)) {
    stop("El vector de datos debe ser numérico.")
  }
  if (length(datos) < 2) {
    stop("Se requieren al menos dos valores para calcular la desviación estándar.")
  }
  desviacion <- sd(datos)
  return(desviacion)
}

# Ejemplo de uso
# datos_ejemplo <- c(10, 12, 23, 23, 16, 23, 21, 16)
# resultado <- calcular_desviacion_estandar(datos_ejemplo)
# print(paste("La desviación estándar es:", resultado))