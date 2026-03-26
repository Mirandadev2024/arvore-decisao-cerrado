# Carregar bibliotecas
library(DBI)
library(RSQLite)
library(dplyr)
library(readxl)

########INSTRUÇÕES IMPORTANTES##########
#para dropar a tabela
#dbExecute(con, "DROP TABLE minha_tabela")

#para remover o banco
#dbDisconnect(con)
#file.remove("meu_banco.db")

########################################

# Caminho do CSV
excel_file <- "Coloque o caminho para o arquivo de dados aqui"

# Ler CSV
dados <- read_excel(excel_file)
head(dados)

dados <- dados %>%
  mutate(
    SP = as.factor(SP),
    AlturaMaxima = as.numeric(AlturaMaxima),
    Savanica = as.factor(Savanica),
    ToleranteaSombra = as.factor(ToleranteaSombra),
    Toleranteaumidade = as.factor(Toleranteaumidade),
    Toleranteageada = as.factor(Toleranteageada),
    Zoocorica = as.factor(Zoocorica),
    DensidadeMadeira = as.numeric(DensidadeMadeira)
  )

#verificar se as colunas foram realmente alteradas
head(dados)

# Criar/conectar ao banco
con <- dbConnect(RSQLite::SQLite(), "meu_banco.db")

# Salvar tabela no banco
dbWriteTable(con, "minha_tabela", dados, overwrite = TRUE)

# Verificar tabelas
dbListTables(con)

query_stats1 <- "
  CREATE UNIQUE INDEX idx_especie_unique ON minha_tabela (SP)
"

dbExecute(con, query_stats1)


#outra forma de fazer query é:

# dados_db <- dbReadTable(con, "minha_tabela")

#dados_db %>%
#  summarise(
#    media = mean(coluna_numerica, na.rm = TRUE),
#    desvio_padrao = sd(coluna_numerica, na.rm = TRUE)
#  )





