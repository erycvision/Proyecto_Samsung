# Leer el archivo
datos_features <- read.table("UCI HAR Dataset/features.txt")

# Ver qué hay dentro
head(datos_features)

# 1. Cargamos los datos de entrenamiento
train_x <- read.table("UCI HAR Dataset/train/X_train.txt")
train_y <- read.table("UCI HAR Dataset/train/y_train.txt")
train_sub <- read.table("UCI HAR Dataset/train/subject_train.txt")

# 2. Hagamos lo mismo para los de prueba (test)
test_x <- read.table("UCI HAR Dataset/test/X_test.txt")
test_y <- read.table("UCI HAR Dataset/test/y_test.txt")
test_sub <- read.table("UCI HAR Dataset/test/subject_test.txt")

# 3. Unimos las columnas de cada grupo
# 'cbind' es "column bind" (pegar columnas)
train_data <- cbind(train_sub, train_y, train_x)
test_data  <- cbind(test_sub, test_y, test_x)

# 4. Unimos las filas (train + test) en un solo gran dataset
# 'rbind' es "row bind" (pegar filas)
all_data <- rbind(train_data, test_data)

# 1. Obtenemos los nombres de las 561 funciones
nombres_columnas <- as.character(datos_features$V2)

# 2. Asignamos nombres a las columnas de 'all_data'
# Asumimos que las primeras 2 columnas son 'sujeto' y 'actividad'
colnames(all_data) <- c("subject", "activity", nombres_columnas)

all_data <- rbind(train_data, test_data)

nombres_columnas <- as.character(datos_features$V2)
colnames(all_data) <- c("subject", "activity", nombres_columnas)

# 1. Identificar las columnas que contienen "mean" o "std"
# También queremos mantener "subject" y "activity"
columnas_deseadas <- grepl("subject|activity|mean|std", colnames(all_data))

# 2. Filtrar el conjunto de datos usando esas columnas
all_data_filtrado <- all_data[, columnas_deseadas]

# 1. Cargar las etiquetas de actividad
activity_labels <- read.table("UCI HAR Dataset/activity_labels.txt")

# 2. Reemplazar los números de 'activity' por sus nombres descriptivos
# Esto toma los números de la columna 'activity' y los busca en la tabla de etiquetas
all_data_filtrado$activity <- factor(all_data_filtrado$activity, 
                                     levels = activity_labels[,1], 
                                     labels = activity_labels[,2])

# Necesitamos la librería dplyr para facilitar la agrupación
# Si no la tienes, instálala con: install.packages("dplyr")
library(dplyr)

# Creamos el dataset final (tidy dataset)
tidy_data <- all_data_filtrado %>%
  group_by(subject, activity) %>%
  summarise_all(mean)

# Finalmente, guardamos el resultado como nos pide la tarea
write.table(tidy_data, "tidy_dataset.txt", row.name=FALSE)

install.packages("dplyr")

library(dplyr)

all_data_filtrado$activity <- factor(all_data_filtrado$activity, 
                                     levels = activity_labels[,1], 
                                     labels = activity_labels[,2])
# Creamos el dataset final (tidy dataset)
tidy_data <- all_data_filtrado %>%
  group_by(subject, activity) %>%
  summarise(across(everything(), mean))

# Guardamos el resultado en un archivo .txt
write.table(tidy_data, "tidy_dataset.txt", row.name = FALSE)
