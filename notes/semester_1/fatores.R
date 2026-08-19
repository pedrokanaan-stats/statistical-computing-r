#Fatores: Estruturas de dados que representam variaveis categoricas 

?factor #(x=character, levels, labels=leves, exclude=NA, ordered=is.ordered(x), nmax=NA)

##Fatores nominais

generos = c("masculino", "feminino", "feminino", "masculino", "feminino")
summary(generos)

generos_fator = factor(generos)
summary(generos_fator)

##Fatores ordinais

avaliacao <- c("medio", "ruim", "bom")
summary(avaliacao)

avaliacao_fator <- factor(avaliacao, ordered = TRUE, levels = c("ruim", "medio", "bom"))
summary(avaliacao_fator)

#DESAFIO

set.seed(42)

avaliacoes_clientes <- sample(
  c("pessimo", "ruim", "bom", "excelente"),
  size = 100,
  replace = T
)

avaliacoes_clientes_fator <- factor(avaliacoes_clientes, ordered = T, levels = c("pessimo", "ruim", "bom", "excelente"))
summary(avaliacoes_clientes_fator)
names(which.max(summary(avaliacoes_clientes_fator)))
