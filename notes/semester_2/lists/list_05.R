# Funções exponenciais são conhecidas por crescerem, e crescerem rápido! Suponha que você
# tenha uma folha de papel; cujas dimensões não são relevantes à excessão da altura, que
# iremos considerar como 0,0001 metro (aproximadamente a altura de uma folha de papel A4).
# Ao dobrar 1 vez essa folha, a nova altura do papel dobrado será o dobro da anterior, ou seja,
# 2 × 0, 0001 metro = 0, 0002 metro. Depois, ao dobrá-la novamente, sua nova altura será de
# 2 × 0, 0002 metro = 0, 0004 metro, e assim por diante. Dessa forma, responda as questões:

# a) Construa uma função que receba um número *k* inteiro representando o número de
# dobras na folha de papel que o usuário deseja fazer. A função deve retornar como
# resposta a altura da folha de papel após as *k* dobras. Considere a altura para k = 0
# como 0, 0001 metro (ou seja, considere a possibilidade do input k=0 e sua respectiv
# resposta). Teste sua função com alguns exemplos.

exp_folha <- function(k){
  altura <- 0.0001*(2^k)
  altura
}

exp_folha(2)

# b) Complemente sua função, tornando impossível o mal uso da função. Por exemplo, caso
# o usuário entre com um *input* não numérico, peça para retornar uma mensagem
# de erro. Caso o usuário entre com um número não inteiro ou um número negativo,
# ela também deve retornar mensagens de erro escritas por você. Teste sua função com
# alguns exemplos.

exp_folha <- function(k){
  if (!is.numeric(k)){
    stop("Erro, entrada não numerica")
  }
  else if (k %% 1 != 0){
    stop("Erro, entrada não inteira")
  }
  else if (k < 0){
    stop("Erro, entrada negativa")
  }
  else{
    0.0001 * (2^k)
  }
}

exp_folha("lalaal")
exp_folha(1.45)
exp_folha(-9)
exp_folha(3)

# c) Complemente sua função da letra "b" para retornar como resposta 3 elementos: o
# número *k* de dobras do papel, a altura final do papel e a seguinte mensagem "Altura
# do papel após xxx dobras foi de xxx metros". Teste sua função com alguns exemplos.

exp_folha <- function(k){
  if (!is.numeric(k)){
    stop("Erro, entrada não numerica")
  }
  else if (k %% 1 != 0){
    stop("Erro, entrada não inteira")
  }
  else if (k < 0){
    stop("Erro, entrada negativa")
  }
  else{
    altura <- 0.001*(2^k)
    cat("Numero de dobras:", k)
    cat("\nAltura:", altura)
    cat("\nA altura do papel após", k, "dobras foi de", altura, "metros")
    
  }
}


# d) Acrescente como input da sua função as seguintes variáveis: altura da folha de papel e
# unidade de medida (metros ou centímetros) do resultado apresentado. Dessa forma, o
# usuário poderá escolher a unidade de medida e a altura da folha de papel. Teste sua
# função com alguns exemplos.

