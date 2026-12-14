# Analizar los cambios de un año a otro

# Importar los datos combinados

datos <- readr::read_csv(
  "data/processed/turismo_tipo_cambio_2018_2025.csv",
  show_col_types = FALSE
)

# Calcular cuánto cambiaron las dos variables

variaciones <- datos |>
  dplyr::arrange(anio) |>
  dplyr::mutate(
    variacion_turistas = round(
      (turistas / dplyr::lag(turistas) - 1) * 100, 2
    ),
    variacion_tipo_cambio = round(
      (tipo_cambio / dplyr::lag(tipo_cambio) - 1) * 100, 2
    )
  )

# Mostrar los resultados

print(variaciones)

# Guardar la nueva tabla

readr::write_csv(
  variaciones,
  "data/processed/variaciones_anuales.csv"
)
