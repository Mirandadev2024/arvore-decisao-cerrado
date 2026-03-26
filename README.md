Projeto: Classificação de Espécies Savânicas vs Florestais com árvore de decisão



Problematização:



O Cerrado é a savana mais biodiversa do planeta. Algumas fitofisionomias vêm passando por processos de adensamento florestal, nos quais espécies típicas de savanas abertas são gradualmente substituídas por espécies florestais, resultando em perda significativa da biodiversidade associada a ambientes abertos.



Modelos capazes de classificar espécies como florestais (adensantes) ou não florestais (não adensantes) podem contribuir para a detecção precoce desse processo. Isso é especialmente útil quando a classificação pode ser feita com base em atributos ecológicos mais facilmente mensuráveis.



Métodos de classificação supervisionada são particularmente adequados para esse tipo de problema, embora seu desenvolvimento e aplicação nesse contexto ainda sejam incipientes.



Descrição: 



Este projeto tem como objetivo prever se uma espécie arbórea é savânica ou florestal com base em atributos morfológicos e ecológicos usando árvores de decisão (Decision Trees) em R.

Ele envolve:

Conversão de variáveis para tipos adequados (numérico ou fator).
Construção e validação de modelos de árvore de decisão (rpart).
Interpretação de métricas de performance e importância de variáveis.
Avaliação de acurácia, sensibilidade, especificidade e outras métricas.

Dados:

O dataset contém informações sobre espécies com colunas como: AlturaMaxima, DensidadeMadeira,ToleranteSombra, Toleranteaumidade, Toleranteageada, Zoocorica
e a coluna da categoria que desejamos prever: Savanica (se a espécie é savânica ou florestal).



Observação:

Prévia à modelagem, foi necessário assegurar a correta tipagem das variáveis, convertendo as variáveis contínuas em formato numérico (ex.: DensidadeMadeira) e as variáveis categóricas em fatores.
Os scripts foram adaptados para ingestão de dados a partir de um banco SQLite, utilizando os pacotes DBI e RSQLite. Essa abordagem permite escalonar a amostra para modelagens futuras, mantendo a coerência dos tipos de dados originais mediante a aplicação de consultas SQL estruturadas e coerção explícita de tipos.

Conclusão:

Ao rodar o modelo, poderá se perceber que esse consegue identificar espécies savânicas vs florestais com moderada acurácia.
Melhor variável preditiva: Toleranteaumidade.
Limitação: tamanho reduzido da amostra e leve viés para florestais (pois são a maioria das espécies nos dados originais).

Próximos passos:

Variar os hiperparâmetros empregados nos scripts, pois configuram apenas um teste inicial.

testar Random Forest

Aumentar a amostra.

Requisitos:

R >= 4.2
Pacotes: dplyr, caret, rpart, rpart.plot, MLmetrics, DBI, RSQLite, readxl

