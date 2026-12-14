# Turismo receptivo en Paraguay (2018–2025)

## Pregunta de investigación

¿Cómo evolucionó la llegada de turistas internacionales a Paraguay entre 2018 y 2025 y qué relación se observa con el tipo de cambio del guaraní frente al dólar estadounidense?

## Objetivo

El objetivo de este trabajo es analizar cómo fue cambiando la cantidad de turistas internacionales que visitaron Paraguay entre 2018 y 2025 y comparar esa evolución con los cambios en el tipo de cambio del guaraní frente al dólar. También busco observar si existe alguna relación entre ambas variables.

## Fuentes de datos

Para este trabajo utilicé información de varias fuentes oficiales:

- **INE y SENATUR:** informe de Turismo Receptivo 2023, del cual extraje los datos históricos de turistas entre 2015 y 2022.
- **INE:** Compendio Estadístico 2023, utilizado para completar el dato de turistas de ese año.
- **Dirección Nacional de Migraciones:** información de turismo correspondiente a 2024.
- **SENATUR:** publicación con los datos de turismo correspondientes a 2025.
- **Banco Mundial:** utilicé su API para obtener el tipo de cambio anual del guaraní frente al dólar.

Los datos se organizaron en archivos CSV para poder trabajar con ellos y unir ambas fuentes utilizando el año.

## Organización del proyecto

El proyecto está dividido en distintas carpetas para mantener los archivos ordenados:

- `data/raw`: contiene los archivos originales descargados.
- `data/processed`: contiene las tablas que preparé y utilicé en el análisis.
- `scripts`: contiene los códigos de R para descargar, preparar y analizar los datos.
- `output`: contiene los gráficos generados.

El informe final está disponible en formato R Markdown y HTML.

## Cómo ejecutar el proyecto

Para poder reproducir el trabajo, primero hay que abrir el archivo `proyecto-final.Rproj` en RStudio.

Los paquetes utilizados son:

- pdftools
- stringr
- dplyr
- readr
- jsonlite
- ggplot2
- knitr
- rmarkdown

Si es la primera vez que se ejecuta el proyecto, hay que instalar estos paquetes con:

```r
install.packages(c(
  "pdftools", "stringr", "dplyr", "readr",
  "jsonlite", "ggplot2", "knitr", "rmarkdown"
))
```

source("scripts/descarga_datos.R")
source("scripts/analisis.R")

## Archivos y resultados

Además de los datos originales y procesados, el proyecto contiene:

- Una tabla con los cambios porcentuales de turistas y tipo de cambio entre años.
- Tres gráficos que muestran la evolución del turismo, el tipo de cambio y la relación entre ambas variables.
- Un informe final con los resultados, las explicaciones y las conclusiones.

## Scripts utilizados

- `descarga_datos.R`: descarga y organiza las dos fuentes de información.
- `analisis.R`: crea los gráficos y calcula la correlación.
- `validar.datos.R`: comprueba que la tabla final no tenga errores.
- `variacion_anual.R`: calcula los cambios porcentuales de cada año.

## Resultado final

El proyecto permitió analizar la evolución del turismo internacional en Paraguay entre 2018 y 2025 y compararla con el tipo de cambio del guaraní frente al dólar.
