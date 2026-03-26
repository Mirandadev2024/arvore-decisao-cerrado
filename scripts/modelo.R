# Carregar pacotes
pacotes <- c("DBI", "RSQLite", "dplyr", "rpart", "rpart.plot", "caret", "MLmetrics")
invisible(lapply(pacotes, library, character.only = TRUE))

#rodar a linha abaixo só em caso da conexão estar inativa
#dados <- dbReadTable(con, "minha_tabela")

set.seed(123)

#A variável dados vem da conexão executada no script ingestao.R
indice <- createDataPartition(dados$Savanica, p = 0.7, list = FALSE)

treino <- dados[indice, ]
teste  <- dados[-indice, ]

modelo <- rpart(
  Savanica ~  AlturaMaxima + Toleranteageada + Zoocorica + Toleranteaumidade + DensidadeMadeira + ToleranteaSombra,
  data = treino,
  method = "class",
  minbucket = 4,
  maxdepth = 4
)

#rpart.plot(modelo)
#type = 1 pode forçar ponto de corte em dados númericos
#type = 5 vai mostrar os valores de densidade da madeira que caíram em cada lado do split, saturando o gráfico
prp(modelo, type = 2, extra = 104, nn = T, fallen.leaves = T, branch.lty = 5, cex = 1.2)

#para salvar o modelo, execute a linha abaixo
#saveRDS(modelo, "modelo_arvore.rds") 

#para ler o modelo, em avaliação futura
#modelo <- readRDS("modelo_arvore.rds")

#salvando resultados em arquivo de texto
sink("resultados.txt")

cat("Informações sobre a validação cruzada")
cat("\n")
printcp(modelo) #informações sobre validação cruzada

cat("\n")
cat("Importância das variáveis:")
cat("\n")
round(modelo$variable.importance, 2)
cat("\n")

cat("Previsões")
cat("\n")
teste$probs <- predict(modelo, teste, type = "class")
teste$probs #probabilidade para os dados de teste para ser savânica ou florestal
cat("\n")

y_pred <- factor(teste$probs, levels = levels(teste$Savanica))
conf <- confusionMatrix(y_pred, teste$Savanica) #a coluna espécie vai ser a categoria
cat("Matriz de confusão")
cat("\n")
print(conf)
cat("\n")
sink() #fechando o arquivo de resultados

#gráfico de barra mostrando a importância das variáveis
#Precisa melhorar as legendas
barplot(modelo$variable.importance, ylim = c(0,50), col = 'lightgray',main = "importância das variáveis
        ", xlab = "variaveis", cex.lab = 0.6, cex.main = 1.2, cex.names = 1.3, font.axis = 2)

