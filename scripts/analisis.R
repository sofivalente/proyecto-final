# 1. Importar los datos combinados

datos <- readr::read_csv(
  "data/processed/turismo_tipo_cambio_2018_2025.csv"
)

# Revisar los datos

dplyr::glimpse(datos)

print(datos)

# 2. Evolución de turistas internacionales

grafico_turismo <- ggplot2::ggplot(
  datos,
  ggplot2::aes(x = anio, y = turistas)
) +
  ggplot2::geom_line(color = "steelblue", linewidth = 1) +
  ggplot2::geom_point(color = "darkblue", size = 3) +
  ggplot2::labs(
    title = "Evolución del turismo internacional en Paraguay",
    x = "Año",
    y = "Cantidad de turistas",
    caption = "Fuente: INE, SENATUR y Dirección Nacional de Migraciones"
  ) +
  ggplot2::scale_x_continuous(breaks = datos$anio) +
  ggplot2::theme_minimal()

# Mostrar el gráfico

print(grafico_turismo)

# Guardar el gráfico

ggplot2::ggsave(
  "output/evolucion_turistas.png",
  plot = grafico_turismo,
  width = 9,
  height = 5,
  dpi = 300
)

file.exists("output/evolucion_turistas.png")

# 3. Evolución del tipo de cambio

grafico_cambio <- ggplot2::ggplot(
  datos,
  ggplot2::aes(x = anio, y = tipo_cambio)
) +
  ggplot2::geom_line(color = "darkorange", linewidth = 1) +
  ggplot2::geom_point(color = "darkred", size = 3) +
  ggplot2::labs(
    title = "Evolución del tipo de cambio en Paraguay",
    x = "Año",
    y = "Guaraníes por dólar",
    caption = "Fuente: Banco Mundial"
  ) +
  ggplot2::scale_x_continuous(breaks = datos$anio) +
  ggplot2::theme_minimal()

# Mostrar el gráfico

print(grafico_cambio)

# Guardar el gráfico

ggplot2::ggsave(
  "output/evolucion_tipo_cambio.png",
  plot = grafico_cambio,
  width = 9,
  height = 5,
  dpi = 300
)

# 4. Relación entre turismo y tipo de cambio

grafico_relacion <- ggplot2::ggplot(
  datos,
  ggplot2::aes(x = tipo_cambio, y = turistas)
) +
  ggplot2::geom_point(color = "darkblue", size = 3) +
  ggplot2::geom_text(
    ggplot2::aes(label = anio),
    vjust = -0.8,
    size = 3
  ) +
  ggplot2::labs(
    title = "Turismo y tipo de cambio en Paraguay",
    x = "Guaraníes por dólar",
    y = "Cantidad de turistas",
    caption = "Fuente: INE, SENATUR y Banco Mundial"
  ) +
  ggplot2::theme_minimal()

# Mostrar el gráfico

print(grafico_relacion)

# Guardar el gráfico

ggplot2::ggsave(
  "output/relacion_turismo_tipo_cambio.png",
  plot = grafico_relacion,
  width = 9,
  height = 5,
  dpi = 300
)

# 5. Calcular la correlación entre las variables

correlacion <- cor(
  datos$turistas,
  datos$tipo_cambio,
  method = "pearson"
)

# Mostrar el resultado

print(correlacion)
