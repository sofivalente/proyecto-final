
# PROYECTO FINAL: TURISMO RECEPTIVO EN PARAGUAY
# Primera fuente: INE y SENATUR


# 1. PREPARAR EL PROYECTO 

# Crear las carpetas 

dir.create("data/raw", recursive = TRUE, showWarnings = FALSE)
dir.create("data/processed", recursive = TRUE, showWarnings = FALSE)


# 2. DESCARGAR LOS DATOS 

# Dirección del documento oficial

url_turismo <- "https://www.ine.gov.py/Publicaciones/Biblioteca/documento/230/ETR2023%20-%20INE_DEEA_SENATUR.pdf"

# Ubicación donde se guardará el PDF

archivo_turismo <- "data/raw/turismo_ine_senatur_2015_2022.pdf"


# Descargar el documento

resultado_descarga <- download.file(
  url = url_turismo,
  destfile = archivo_turismo,
  mode = "wb"
)

# Comprobar que la descarga funcionó

if (resultado_descarga != 0 || !file.exists(archivo_turismo)) {
  stop("No se pudo descargar el documento.")
}

cat("Tamaño del PDF:", file.info(archivo_turismo)$size, "bytes\n")


# 3. LEER EL PDF 

# Comprobar que el paquete necesario esté instalado

if (!requireNamespace("pdftools", quietly = TRUE)) {
  stop("Falta instalar pdftools. Ejecutá install.packages('pdftools') en Console.")
}

# Extraer el texto del documento

texto_pdf <- pdftools::pdf_text(archivo_turismo)

# Seleccionar la página 7, donde está la tabla histórica

lineas_turismo <- strsplit(texto_pdf[7], "\n")[[1]]


# 4. EXTRAER LAS FILAS DE TURISTAS 

# Identificar las líneas que contienen cada año

filas_turismo <- grep(
  "^[[:space:]]*AÑO[[:space:]]+[0-9]{4}",
  lineas_turismo,
  value = TRUE
)

# Comprobar que encontramos los ocho años

if (length(filas_turismo) != 8) {
  stop("La cantidad de filas encontradas no coincide con lo esperado.")
}


# 5. LIMPIAR Y ORGANIZAR LOS DATOS 

# Extraer el año y la cantidad de turistas

extraido <- stringr::str_match(
  filas_turismo,
  "AÑO\\s+(\\d{4})\\s+([0-9.]+)"
)

# Crear una tabla con las dos variables

datos_turismo <- data.frame(
  anio = as.integer(extraido[, 2]),
  turistas = as.numeric(gsub("\\.", "", extraido[, 3]))
)


# 6. COMPROBAR LOS RESULTADOS 

# Revisar la estructura

str(datos_turismo)

# Cantidad de filas

cat("Cantidad de filas:", nrow(datos_turismo), "\n")

# Valores faltantes

cat("Valores faltantes:", sum(is.na(datos_turismo)), "\n")

# Años duplicados

cat("Años duplicados:", anyDuplicated(datos_turismo$anio), "\n")

# Detener el código si hay problemas

if (anyNA(datos_turismo)) {
  stop("Hay valores faltantes en los datos.")
}

if (anyDuplicated(datos_turismo$anio) > 0) {
  stop("Hay años duplicados.")
}


# 7. GUARDAR LOS DATOS PROCESADOS

readr::write_csv(
  datos_turismo,
  "data/processed/turistas_paraguay_2015_2022.csv"
)

# Comprobar que el archivo se guardó

if (file.exists("data/processed/turistas_paraguay_2015_2022.csv")) {
  message("Los datos se guardaron correctamente.")
}

# 8. Incorporar los datos de turismo de 2023 a 2025

datos_recientes <- data.frame(
  anio = c(2023, 2024, 2025),
  turistas = c(864066, 1061338, 2029678)
)

# Unir los datos históricos con los más recientes

datos_turismo_final <- dplyr::bind_rows(
  datos_turismo |> dplyr::filter(anio >= 2018),
  datos_recientes
) |>
  dplyr::arrange(anio)

# Revisar la tabla final

print(datos_turismo_final)

# Comprobar la cantidad de registros

nrow(datos_turismo_final)

# Guardar la tabla final

readr::write_csv(
  datos_turismo_final,
  "data/processed/turistas_paraguay_2018_2025.csv"
)

nrow(datos_turismo_final)

sum(is.na(datos_turismo_final))

anyDuplicated(datos_turismo_final$anio)

file.exists("data/processed/turistas_paraguay_2018_2025.csv")

requireNamespace("jsonlite", quietly = TRUE)

# 9. Descargar datos del tipo de cambio

# Fuente: Banco Mundial

url_tipo_cambio <- "https://api.worldbank.org/v2/country/PRY/indicator/PA.NUS.FCRF?date=2018:2025&format=json&per_page=100"

archivo_tipo_cambio <- "data/raw/tipo_cambio_banco_mundial.json"

# Descargar los datos

download.file(
  url_tipo_cambio,
  archivo_tipo_cambio,
  mode = "wb"
)

# Leer la información descargada

respuesta_tc <- jsonlite::fromJSON(archivo_tipo_cambio)

# Revisar qué información contiene

str(respuesta_tc)

# 10. Organizar los datos del tipo de cambio

datos_tipo_cambio <- respuesta_tc[[2]] |>
  dplyr::transmute(
    anio = as.integer(date),
    tipo_cambio = value
  ) |>
  dplyr::arrange(anio)

# Mostrar la tabla

print(datos_tipo_cambio)

# Revisar la estructura

str(datos_tipo_cambio)

# Comprobar los registros y posibles errores

nrow(datos_tipo_cambio)

sum(is.na(datos_tipo_cambio))

anyDuplicated(datos_tipo_cambio$anio)

# Guardar los datos procesados

readr::write_csv(
  datos_tipo_cambio,
  "data/processed/tipo_cambio_paraguay_2018_2025.csv"
)

# 11. Unir las dos fuentes de datos

# Revisar las cantidades de registros antes de unir

nrow(datos_turismo_final)
nrow(datos_tipo_cambio)

# Revisar los años de cada fuente

dplyr::count(datos_turismo_final, anio)
dplyr::count(datos_tipo_cambio, anio)

# Comprobar si hay años de turismo sin coincidencia
# en la tabla del tipo de cambio

dplyr::anti_join(
  datos_turismo_final,
  datos_tipo_cambio,
  by = "anio"
)

# Unir ambas tablas utilizando el año

datos_combinados <- dplyr::left_join(
  datos_turismo_final,
  datos_tipo_cambio,
  by = "anio"
)

# Ordenar los datos por año

datos_combinados <- dplyr::arrange(
  datos_combinados,
  anio
)

# Revisar el resultado

print(datos_combinados)

# Comprobar la cantidad de filas después de la unión

nrow(datos_combinados)

# Revisar valores faltantes

sum(is.na(datos_combinados))

# Guardar la tabla combinada

readr::write_csv(
  datos_combinados,
  "data/processed/turismo_tipo_cambio_2018_2025.csv"
)

