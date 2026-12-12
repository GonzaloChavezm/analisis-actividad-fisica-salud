# Proyecto final: actividad física, sueño y glucosa
# Ejecutar desde la carpeta del proyecto.

# 1. Instalar paquetes (solo la primera vez)
paquetes <- c("readr", "dplyr", "ggplot2", "knitr", "broom", "car", "effectsize")
faltan <- paquetes[!paquetes %in% rownames(installed.packages())]
if (length(faltan) > 0) install.packages(faltan)

library(readr)
library(dplyr)
library(ggplot2)
library(knitr)
library(car)

# 2. Importar datos
datos <- read_csv("datos_salud_actividad_fisica.csv", show_col_types = FALSE)

# 3. Revisión de la base
dim(datos)
str(datos)
head(datos)
colSums(is.na(datos))
sum(duplicated(datos))

# 4. Clasificar las variables categóricas
datos <- datos %>%
  mutate(
    actividad_fisica = factor(actividad_fisica,
      levels = c("Baja", "Moderada", "Alta"), ordered = TRUE),
    calidad_sueno = factor(calidad_sueno,
      levels = c("Regular", "Buena"), ordered = TRUE),
    sexo = factor(sexo)
  )

# 5. Estadística descriptiva
summary(datos)
datos %>%
  summarise(
    n = n(),
    edad_media = mean(edad_anios),
    edad_sd = sd(edad_anios),
    cintura_media = mean(circunferencia_abdominal_cm),
    cintura_sd = sd(circunferencia_abdominal_cm),
    glucosa_media = mean(glucosa_ayunas_mg_dl),
    glucosa_sd = sd(glucosa_ayunas_mg_dl)
  )

count(datos, sexo)
count(datos, actividad_fisica)
count(datos, calidad_sueno)

# 6. Pregunta A: Chi-cuadrado
tabla_sueno <- table(datos$actividad_fisica, datos$calidad_sueno)
tabla_sueno
prueba_chi <- chisq.test(tabla_sueno, correct = FALSE)
prueba_chi
prueba_chi$expected

# Tamaño del efecto: V de Cramer
chi2 <- as.numeric(prueba_chi$statistic)
n <- sum(tabla_sueno)
v_cramer <- sqrt(chi2 / (n * min(nrow(tabla_sueno)-1, ncol(tabla_sueno)-1)))
v_cramer

# Gráfico de barras apiladas
ggplot(datos, aes(x = actividad_fisica, fill = calidad_sueno)) +
  geom_bar(position = "dodge") +
  labs(title = "Calidad del sueño según actividad física",
       x = "Nivel de actividad física", y = "Número de participantes",
       fill = "Calidad del sueño") +
  theme_minimal()

# 7. Pregunta B: ANOVA de un factor
datos %>%
  group_by(actividad_fisica) %>%
  summarise(n = n(), media = mean(glucosa_ayunas_mg_dl),
            desviacion = sd(glucosa_ayunas_mg_dl),
            mediana = median(glucosa_ayunas_mg_dl))

modelo_anova <- aov(glucosa_ayunas_mg_dl ~ actividad_fisica, data = datos)
summary(modelo_anova)

# Comprobación de supuestos
by(datos$glucosa_ayunas_mg_dl, datos$actividad_fisica, shapiro.test)
leveneTest(glucosa_ayunas_mg_dl ~ actividad_fisica, data = datos)

# Comparaciones posteriores (aunque el ANOVA global no sea significativo,
# se reportan solo si el curso/profesor lo solicita)
TukeyHSD(modelo_anova)

ggplot(datos, aes(x = actividad_fisica, y = glucosa_ayunas_mg_dl,
                  fill = actividad_fisica)) +
  geom_boxplot(show.legend = FALSE) +
  labs(title = "Glucosa en ayunas según actividad física",
       x = "Nivel de actividad física", y = "Glucosa (mg/dL)") +
  theme_minimal()

# 8. Pregunta C: regresión lineal simple
modelo_regresion <- lm(glucosa_ayunas_mg_dl ~ circunferencia_abdominal_cm,
                       data = datos)
summary(modelo_regresion)
confint(modelo_regresion)

# Diagnóstico de residuos
shapiro.test(residuals(modelo_regresion))
par(mfrow = c(2, 2))
plot(modelo_regresion)
par(mfrow = c(1, 1))

# Gráfico de dispersión con recta de regresión
ggplot(datos, aes(x = circunferencia_abdominal_cm,
                  y = glucosa_ayunas_mg_dl)) +
  geom_point() +
  geom_smooth(method = "lm", se = TRUE) +
  labs(title = "Circunferencia abdominal y glucosa en ayunas",
       x = "Circunferencia abdominal (cm)",
       y = "Glucosa en ayunas (mg/dL)") +
  theme_minimal()

# 9. Guardar resultados básicos
write.csv(as.data.frame(tabla_sueno), "tabla_actividad_sueno.csv",
          row.names = FALSE)
