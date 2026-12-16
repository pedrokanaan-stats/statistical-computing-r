# LISTAS ------------------------------------------------------------------

#Estruturas de dados heterogênea e aninhada
#Retorno padrão para modelos estatísticos, objetos de gráficos e JSON/XML

#INSPEÇÃO E VISUALIZAÇÃO

sua_lista <- list(num = 1, letras = "abc",logico = TRUE)

##View
View(sua_lista)

#INDEXAÇÃO E EXTRAÇÃO

##Colchete simples: Retorna sub-lista
sua_lista[1]

##Colchete duplo: Extrai o conteúdo bruto
sua_lista[[1]]

##Operador $: Busca por nome
sua_lista$num

##purrr::pluck(): Extração funcional e segura; Equivalente ao [[]]

#### **Enunciado do Problema**

# 1. Transforme o banco de dados `airquality` em uma lista dividida por mês usando `split()`[6].
# 2. Extraia o vetor de radiação solar do mês 6 (Junho) utilizando [[]], $ e pluck().
# 3. Demonstre a diferença prática de comportamento entre a sub-lista obtida por `[`
# e o vetor numérico retornado por `[[` ao calcular a média da radiação.
# 4. Crie uma função reutilizável `extrair_dados_mes(lista_dados, mes, variavel)`
# com validação de presença dos dados.

library(tidyverse)

banco_meses <- airquality %>% split(.$Month)
banco_meses[["6"]]$Solar.R

