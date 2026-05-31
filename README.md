# Proyecto de Análisis de Datos Samsung

Este repositorio contiene el script `run_analysis.R` que procesa los datos de acelerómetros del smartphone Samsung Galaxy S.

## Pasos realizados por el script:
1. Fusiona los conjuntos de entrenamiento y prueba.
2. Extrae solo las mediciones de media (mean) y desviación estándar (std).
3. Utiliza nombres de actividades descriptivos (ej. WALKING).
4. Asigna nombres descriptivos a las variables.
5. Crea un segundo conjunto de datos independiente con el promedio de cada variable para cada actividad y sujeto.

## Cómo ejecutarlo:
1. Asegúrate de tener los datos de "UCI HAR Dataset" en tu directorio de trabajo.
2. Ejecuta el script `run_analysis.R` en RStudio.
3. El resultado se guardará en `tidy_dataset.txt`.