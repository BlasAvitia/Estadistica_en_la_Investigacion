## Blas Avitia Arellano
## 2327168
## 27/10/2026

##EXAMEN
## 4.2 Construcción de los datos

datos <-data.frame(
  Parcela = sprintf("P%02d", 1:30),
  Tratamiento = factor(
    rep(c("Testigo", "Ligero", "Moderado"), each = 10),
    levels = c("Testigo", "Ligero", "Moderado")
    ),
Area_basal_inicial = c(32,26,39,29,43,35,28,41,34,37,
                       31,42,27,38,33,45,29,40,36,44,
                       30,37,46,28,41,34,43,32,39,35
),
Incremento = c(1.32,1.16,1.61,1.42,1.59,
               1.27,1.35,1.54,1.43,1.62,
               1.48,1.72,1.39,1.82,1.61,
               1.53,1.88,1.67,1.59,1.76,
               1.57,1.93,1.81,2.08,1.69,
               1.84,2.16,1.73,1.98,1.88
)
)
testigo <- subset(datos, Tratamiento == "Testigo")
dos_grupos <- droplevels(
  subset(datos, Tratamiento %in% c("Testigo", "Moderado"))
)
str(datos)

table(datos$tratamiento)

## 4.3 Actividad A. Estadísitica descriptiva
## Calcular por tratamiento: tamaño de muestra, media, mediana, desviación estándar, varianza, mínimo, máximo y coeficiente de variación del incrmento. Puede emplear mean, median, sd, var, min y max



resultados <- datos %>%
  group_by(Tratamiento) %>%
  summarise(
    n        = sum(!is.na(Incremento)),
    Media    = mean(Incremento, na.rm = TRUE),
    Mediana  = median(Incremento, na.rm = TRUE),
    DE       = sd(Incremento, na.rm = TRUE),
    Varianza = var(Incremento, na.rm = TRUE),
    Minimo   = min(Incremento, na.rm = TRUE),
    Maximo   = max(Incremento, na.rm = TRUE),
    CV       = ifelse(Media != 0, 100 * DE / Media, NA_real_),
    .groups  = "drop"
  )
print(resultados)

## el tratamiento Moderado presenta la mayor media 1.87, así como la mayor dispersión absoluta IGUAL A 0.59
## Porque puede deberse al azar ya que no existe mucha diferencia en las varianzas

## 4.4 Actividad B Representación gráfica


op <- par(no.readonly = TRUE)
# Márgenes: inferior, izquierdo, superior y derecho
par(mar = c(5, 7, 3, 2))

boxplot(
  Incremento ~ Tratamiento,
  data = datos,
  col = c("#D9D9D9", "#A6CEE3", "#B2DF8A"),
  xlab = "Area_basal_inicial",
  ylab = expression(
    "Incremento (" *
      plain(m)^2 ~ plain(ha)^{-1} ~ "año"^{-1} * ")"
  ),
  outline = FALSE
)

set.seed(123)

stripchart(
  Incremento ~ Tratamiento,
  data = datos,
  vertical = TRUE,
  method = "jitter",
  jitter = 0.10,
  pch = 16,
  col = "#333333",
  add = TRUE
)

## El testigo presenta los valores mas bajos en el incremento y el tratamiento Moderado presenta los valores más altos, así como los valores máximos, se observa una tendencia creciente del incremento.

modelo_reg <- lm(Incremento ~ Area_basal_inicial, data = testigo)

plot(
  testigo$Area_basal_inicial, testigo$Incremento,
  pch = 16, col = "green",
  xlab = "Área basal inicial (m² ha⁻¹)",
  ylab = "Incremento de área basal (m² ha⁻¹ año⁻¹)"
)
abline(modelo_reg, col = "red", lwd = 2)

## Se presenta una relación positiva entre el área basal inicial y el incremento anual pero muestra valores dispersos.

## 4.5 C. CORRELACIÓN DE PEARSON


resultado_cor <- cor.test(
  Testigo$Area_basal_inicial, Testigo$Incremento,
  method = "pearson", alternative = "two.sided"
)
resultado_cor





