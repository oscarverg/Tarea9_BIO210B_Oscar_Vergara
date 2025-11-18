
#Script de R: graficar_distribucion.R

#Recibe un archivo como entrada, en formato .csv y la ruta del archivo de salida para el gráfico de 
#dicho archivo .csv. Este último se guarda en la carpeta resultados/.

#----------------------------

#!/usr/bin/env Rscript
#Esto indica al sistema operativo que el archivo debe ejecutarse usando Rscript




#Lectura de los argumentos de la consola

#args <- commandArgs(trailingOnly = TRUE)
#commandArgs obtiene todos los argumentos pasados por consola, sin incluir los que usa R internamente

#if (length(args) != 2) {stop("Uso: Rscript graficar_distribucion.R archivo_entrada.csv archivo_salida.png")}
#Si el usuario entrega mas o menos de 2 argumentos el programa se detiene, indicando el uso correcto

#input_csv <- args[1]
#output_png <- args[2]
#Guarda el argumento en variables, tanto el csv entregado como el nombre de la figura de salida

#if (!file.exists(input_csv)) {stop(paste("El archivo", input_csv, "no existe."))}
#Si el archivo no existe, devuelve un print de que el archivo csv no existe

#----------------------------

#Leer CSV con encabezado

#data <- read.csv(input_csv, header=TRUE)
#Carga archivo csv como dataframe, incluyendo encabezados de las columnas

#cools_needed <- c("A", "G", "C", "T")
#Define las columnas requeridas en el csv (A, C, T, y G)

#if (length(missing) > 0) {stop(paste("Faltan columnas en el CSV:", paste(missing, collapse = ", ")))}
#Si falta al menos una columna, el programa se detiene e informa que faltan columnas

#----------------------------

#Crear figura PNG (4 subgráficos)






#Corrección de Chatgpt:

# -----------------------------------------------------------
# Script: graficar_distribucion.R
# Uso:
#   Rscript graficar_distribucion.R input.csv output.png
# -----------------------------------------------------------

# Leer argumentos
args <- commandArgs(trailingOnly = TRUE)

if (length(args) != 2) {
  stop("Uso: Rscript graficar_distribucion.R archivo_entrada.csv archivo_salida.png")
}

input_csv <- args[1]
output_png <- args[2]

# Verificar existencia del archivo CSV
if (!file.exists(input_csv)) {
  stop(paste("El archivo", input_csv, "no existe."))
}

# Leer CSV con encabezado
data <- read.csv(input_csv, header = TRUE)

# Verificar columnas obligatorias
cols_needed <- c("A", "G", "T", "C")
missing_cols <- setdiff(cols_needed, colnames(data))

if (length(missing_cols) > 0) {
  stop(paste("Faltan columnas en el CSV:", paste(missing_cols, collapse = ", ")))
}

# Crear figura PNG con 4 subgráficos
png(output_png, width = 1200, height = 1200)

par(mfrow = c(2, 2))

boxplot(data$A,
        main = "% Adenina (A)",
        ylab = "Proporción")

boxplot(data$G,
        main = "% Guanina (G)",
        ylab = "Proporción")

boxplot(data$T,
        main = "% Timina (T)",
        ylab = "Proporción")

boxplot(data$C,
        main = "% Citosina (C)",
        ylab = "Proporción")

dev.off()

cat("Gráfico guardado en:", output_png, "\n")

png(output_png, width= 1200, height = 1200)
#Abre dispositivo gráfico donde se almacenará la imagen (a partir de aquí todo lo graficado se
#guardará en el archivo png)

par(mfrow = c(2,2))
#Divide el espacio para 4 figuras, en una disposición de cuadrícula

boxplot (data$A, main= "% Adenina(A)", ylab= "Proporción")
#Crea boxplot con los datos de la columna A. Marca título de la figura y nombre del eje Y.
boxplot(data$G, main= "% Guanina(G)", ylab= "Proporción")
#repite lo mismo para el resto de bases
boxplot(data$C, main= "% Citosina(C)", ylab= "Proporción")

boxplot(data$T, main= "% Timina(T)", ylab= "Proporción")

dev.off()
#finaliza escritura del archivo png
cat("Gráfico guardado en:", output_png, "\n")
#imprime mensaje informando donde quedo guardada la imagen
