# Lista de pacotes necessários
pacotes <- c("readxl", "DBI", "RSQLite", "dplyr", "rpart", "rpart.plot", "caret", "MLmetrics")

# Instalar pacotes que não estão instalados
instalar <- pacotes[!(pacotes %in% installed.packages()[, "Package"])]

if(length(instalar)) {
  install.packages(instalar)
}
