# Libro de Códigos (CodeBook)

Este archivo describe las variables del conjunto de datos limpio `tidy_dataset.txt`.

- **subject**: Identificador del voluntario (del 1 al 30).
- **activity**: Actividad realizada (WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING).
- **Mediciones**: Todas las demás variables son el promedio de las mediciones de los sensores para cada sujeto y actividad. Los nombres siguen la estructura original:
  - tBodyAcc-mean()-X
- tBodyAcc-std()-X
- ... (y así sucesivamente para las 79 variables restantes).