# Proyecto final: actividad física, sueño y glucosa

## Descripción
Análisis estadístico de una base de datos docente de 90 participantes. Se estudian:
1. Asociación entre actividad física y calidad del sueño.
2. Diferencias de glucosa según nivel de actividad física.
3. Capacidad de la circunferencia abdominal para predecir glucosa en ayunas.

**Nota:** la base de datos es simulada con fines docentes; no representa una muestra clínica real.

## Archivos
- `datos_salud_actividad_fisica.csv`: base de datos original en CSV.
- `informe.qmd`: documento reproducible de Quarto que genera el informe HTML.
- `analisis.R`: script con los análisis y gráficos.
- `README.md`: instrucciones del proyecto.

## Requisitos
- R y RStudio.
- Quarto instalado.
- Paquetes de R: `readr`, `dplyr`, `ggplot2`, `knitr`, `car`.

## Cómo reproducir el análisis
1. Descargar o clonar este repositorio.
2. Abrir la carpeta del proyecto en RStudio.
3. Abrir `informe.qmd`.
4. Instalar los paquetes que falten:
   `install.packages(c("readr", "dplyr", "ggplot2", "knitr", "car"))`
5. Renderizar el archivo `informe.qmd` con el botón **Render** o ejecutar:
   `quarto render informe.qmd`
6. Se generará `informe.html`.

También se puede ejecutar `analisis.R` desde la carpeta del proyecto.

## Resultados principales
- Chi-cuadrado: X²(2) = 7.185; p = 0.0275.
- ANOVA: F(2,87) = 2.674; p = 0.0746.
- Regresión lineal: pendiente = 0.4758; p = 0.0000215; R² = 0.186.

## Consideraciones
Se utiliza un nivel de significancia de 0.05. Los resultados muestran asociaciones estadísticas, no causalidad. La interpretación debe limitarse a la base docente proporcionada.
