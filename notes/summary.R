# Manipulation ------------------------------------------------------------

#filter: Filtra linhas com condicoes

##filter(data, idade > 10)

#select: seleciona as variaveis (colunas)

##select(data, idade, nome)

###starts_with, ends_with, contains...

##mutate: Cria ou transforma colunas

##mutate(data, idade = idade + 10)

#rename: renomeia variaveis

###rename(arroz = rice)

#arrange: Ordena linhas

##arrange(data, idade) ou arrange(data, desc(idade))

#summarise: Resume dados

##summarise(data, total = n(), media = mean(...))

#Group_by: Agrupa dados

##group_by(data, ano)

#count: Conta frequencias

##count(dados, cidade)

#slice: Seleciona linhas por posicao

##slice(data, 1:10)

# Reading -----------------------------------------------------------------

#read_csv/excel

#write_csv/excel

# Visualization -----------------------------------------------------------

#ggplot(data = , mapping = aes(x,y,color,size,group,alpha,label,shape,fill))

#Para variáveis contínuas


##geom_histogram(bins,binwidth,fill,color,alpha,na.rm) Uso recomendado: distribuição de uma variável contínua

##geom_density(bw,fill,color,alpha,na.rm) Uso recomendado: distribuição suavizada, comparar múltiplas distribuições

##geom_boxplot(varwidth,outlier.color/shape/size/alpha,fill,color) com x categorico so recomendado: mostrar quartis, mediana e outliers


#Para variáveis categóricas


##geom_bar(width,fill,color,alpha,na.rm) Uso recomendado: frequência de categorias

##geom_col(width,fill,color,alpha,na.rm) Uso recomendado: comparar valores agregados por categoria


#Duas variáveis quantitativas


##geom_point(size,shape,color,alpha,na.rm) Uso recomendado: relação entre duas variáveis contínuas

#geom_smooth(method,formula,se,level,span,linetype,color,fill) Uso recomendado: mostrar padrão/relação com confiança


#Variável numérica + categórica


##geom_boxplot()

##geom_jitter(width,height,size,alpha,color) Uso recomendado: mostrar cada observação dentro da categoria


#Duas variáveis categóricas


##geom_count(size,shape,color) Uso recomendado: frequência conjunta de duas categóricas


# Position ----------------------------------------------------------------

# position = "identity"	Posição original (padrão para pontos)	geom_point()
# position = "stack"	Empilha (padrão para barras)	geom_bar(), geom_area()
# position = "dodge"	Coloca lado a lado	geom_bar(), geom_boxplot()
# position = "fill"	Empilha com altura total = 1 (proporções)	geom_bar(), geom_area()
# position = "jitter"	Adiciona ruído aleatório	geom_point()
# position = "dodge2"	Dodge com largura ajustável	geom_boxplot()

# Panels ------------------------------------------------------------------

# Painéis em grade (uma variável)
facet_wrap(
  ~ categoria,            # variável para dividir
  ncol = 3,               # número de colunas
  nrow = 2,               # número de linhas
  scales = "free",        # "fixed" (padrão), "free", "free_x", "free_y"
  labeller = label_both   # "label_value" (padrão), "label_both", "label_parsed"
)

# Grade matricial (duas variáveis)
facet_grid(
  rows = vars(categoria1),  # variável nas linhas
  cols = vars(categoria2),  # variável nas colunas
  scales = "free",
  space = "fixed",          # "free" para espaço proporcional
  labeller = label_both
)

# Estructure --------------------------------------------------------------

# Fluxo típico de construção:
ggplot(dados, aes(x = idade, y = salario, color = cidade)) +   # base + mapeamento
  geom_point(alpha = 0.6, size = 2) +                          # pontos
  geom_smooth(method = "lm", se = TRUE) +                      # tendência
  scale_color_viridis_d() +                                    # cores
  scale_x_continuous(limits = c(0, 80)) +                      # eixos
  labs(title = "Salário por Idade") +                          # rótulos
  theme_minimal() +                                            # tema
  theme(legend.position = "bottom")                            # ajuste fino

# Data Import -------------------------------------------------------------

#readcsv(path/url)

#janitor::clean_names(data) transforma as variaveis em snake case