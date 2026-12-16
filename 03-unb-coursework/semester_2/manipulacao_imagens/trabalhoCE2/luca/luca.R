library(magick)

# CARREGAMENTO DAS IMAGENS

caminho <- "C:/Users/lucaz/OneDrive/Documentos/trabalhoCE2/apresentacao/imagens_animacao"

# procura o arquivo pelo nome, sem precisar saber a extensão
achar <- function(nome) {
  list.files(caminho, pattern = paste0("^", nome, "\\."), full.names = TRUE)[1]
}

# padroniza o tamanho sem distorcer (completa com fundo branco)
padronizar <- function(img, tamanho) {
  img |>
    image_resize(tamanho) |>
    image_extent(tamanho, gravity = "center", color = "white")
}

vasco1898 <- image_read(achar("vasco1898")) |> padronizar("500x400")
vasco1903 <- image_read(achar("vasco1903")) |> padronizar("500x400")
vasco1920 <- image_read(achar("vasco1920")) |> padronizar("500x400")
vasco2021 <- image_read(achar("vasco2021")) |> padronizar("500x400")

tornado  <- image_read(achar("tornado"))  |> padronizar("300x300")
leonhart <- image_read(achar("leonhart")) |> padronizar("300x300")
bonzini  <- image_read(achar("bonzini"))  |> padronizar("300x300")
fireball <- image_read(achar("fireball")) |> padronizar("300x300")

grafico1 <- image_read(achar("grafico1")) |> padronizar("300x300")
grafico2 <- image_read(achar("grafico2")) |> padronizar("300x300")
logounb  <- image_read(achar("logounb"))


# junta 2 gráficos em um único vetor
lote <- c(grafico1, grafico2)

length(lote) # O R enxerga como um vetor de ponteiros de tamanho 2

# FUNÇÃO image_composite
# cola uma imagem secundária (logo, selo, gráfico) sobre uma imagem base,
# mantendo as dimensões do fundo e respeitando canais de transparência

# sintaxe e principais parâmetros:
# image_composite(
#   image,                      # Imagem base (fundo)
#   composite_image,            # Imagem secundária que vai por cima (selo/logo)
#   operator = "over",          # Modo de mistura ("over", "blend", "multiply", "screen")
#   offset = "+0+0",            # Deslocamento fino em pixels a partir da âncora
#   gravity = "northwest"       # Ponto de ancoragem ("center", "southeast", etc.)
# )

# cria um selo pequeno (tamanho 1)
selo <- image_resize(logounb, "70x70")

# automação sem loop 'for': como 'lote' tem tamanho 2 e 'selo' tem tamanho 1,
# o R faz reciclagem automática e aplica o selo nas duas imagens de uma vez
lote_com_selo <- image_composite(
  image = lote,
  composite_image = selo,
  operator = "over",
  gravity = "southeast",
  offset = "+10+10"
)

print(lote_com_selo) # mostra no Viewer que ambas receberam o selo


# COMPOSIÇÃO EM GRADE 2D

# FUNÇÃO image_montage
# enquanto o image_append() cola imagens em linha reta,
# o image_montage() organiza várias imagens em grades 2D com margem e sombra

# sintaxe e principais parâmetros:
# image_montage(
#   image,                      # Vetor magick-image com 2 ou mais imagens
#   geometry = NULL,            # Tamanho e espaçamento entre quadros (ex: "+15+15")
#   tile = NULL,                # Formato da grade "ColunasxLinhas" (ex: "2x2")
#   gravity = "center",         # Alinhamento dentro de cada célula da grade
#   bg = "white",               # Cor de fundo por trás das imagens
#   shadow = FALSE              # Se TRUE, projeta sombra atrás de cada quadro
# )

# monta um painel 2x2 juntando as 4 fotos em 1 imagem única
grade <- c(tornado, leonhart, bonzini, fireball) |> 
  image_montage(
    tile = "2x2",
    geometry = "+15+15",
    bg = "#e9ecef",
    shadow = TRUE
  )

length(grade)
print(grade)


# TRANSIÇÕES E ANIMAÇÕES

# FUNÇÃO image_morph
# faz o oposto do append/montage: expande um vetor de 2 imagens gerando
# quadros intermediários que interpolam cores e formas entre uma e outra.

# sintaxe e principais parâmetros:
# image_morph(
#   image,                      # Vetor com 2 ou mais imagens de mesmo tamanho
#   frames = 8                  # Quantidade de quadros intermediários gerados
# )

transicao <- image_morph(lote_com_selo, frames = 8)
length(transicao) # Expandiu de 2 imagens para 10 quadros (2 originais + 8 interpolados)

# FUNÇÃO image_animate
# transforma um vetor de quadros em um GIF animado adicionando metadados de tempo.

# sintaxe e principais parâmetros:
# image_animate(
#   image,                      # Vetor magick-image com os quadros da animação
#   fps = 10,                   # Quadros por segundo (precisa ser divisor de 100)
#   loop = 0,                   # Número de repetições (0 = loop infinito)
#   dispose = "background",     # Limpeza do quadro anterior ("background", "previous", "none")
#   optimize = FALSE            # Se TRUE, comprime o GIF reaproveitando pixels iguais
# )

# GIF com as 4 fotos do Vasco: cada foto vira um quadro, todos com o mesmo tempo
fotos <- c(vasco1898, vasco1903, vasco1920, vasco2021)
length(fotos)

gif <- image_animate(fotos, fps = 1, loop = 0)
print(gif)


# APLICAÇÃO NA ESTATÍSTICA: DADOS DE PIXELS

# FUNÇÃO image_data e image_quantize
# para a Estatística, uma imagem é um array numérico (Canais RGB x Largura x Altura).

pixels_raw <- image_data(logo, channels = "rgb")
dim(pixels_raw) # 3 canais (R, G, B) x Largura x Altura

# média estatística de intensidade (0 a 255) em cada canal de cor (R, G, B)
apply(pixels_raw, MARGIN = 1, FUN = function(canal) mean(as.integer(canal)))

# clusterização de cores: resume a imagem nas 4 cores mais representativas
logo_cluster <- image_quantize(logo, max = 4)
print(image_append(c(logo, logo_cluster)))


# EXPORTAÇÃO EM LOTE SEM FOR (REFERÊNCIA)

# Como image_write() salva um arquivo por vez, para exportar várias fotos
# separadamente sem usar 'for', combinamos com mapply():

# mapply(
#   FUN = image_write,
#   image = as.list(lote_com_selo),
#   path = c("saida_1.png", "saida_2.png")
# )


# ENCERRAMENTO: SIMULAÇÃO DE MONTE CARLO PARA ESTIMAR PI

# FUNÇÃO image_graph
# abre um dispositivo gráfico na memória do R: cada gráfico plotado vira
# automaticamente um quadro (frame) dentro de um vetor magick-image

# sintaxe e principais parâmetros:
# image_graph(
#   width = 800,                # Largura da tela em pixels
#   height = 600,               # Altura da tela em pixels
#   bg = "white",               # Cor de fundo ("white" ou "transparent")
#   res = 72                    # Resolução em DPI
# )

set.seed(42)
n_max <- 3000

# sorteia todos os dardos no quadrado [-1, 1] x [-1, 1] (Área = 4)
x <- runif(n_max, min = -1, max = 1)
y <- runif(n_max, min = -1, max = 1)

# verifica quais caíram dentro da circunferência inscrita x^2 + y^2 <= 1 (Área = pi)
no_circulo <- (x^2 + y^2) <= 1

# quantidade acumulada de dardos por quadro da animação
etapas <- c(25, 100, 300, 800, 1500, 3000)
theta <- seq(0, 2 * pi, length.out = 300)

# abre o dispositivo gráfico na memória
telas <- image_graph(width = 520, height = 560, res = 96)

# gera cada quadro sem usar loop 'for'
invisible(lapply(etapas, function(n) {
  x_atual <- x[1:n]
  y_atual <- y[1:n]
  dentro <- no_circulo[1:n]
  
  n_circulo <- sum(dentro)
  n_so_quadrado <- n - n_circulo
  pi_estimado <- 4 * (n_circulo / n)
  
  # pty = "s" garante que o gráfico seja um quadrado perfeito
  # xaxs/yaxs = "i" faz os limites [-1, 1] encostarem exatamente na borda
  par(pty = "s", mar = c(4.8, 2, 3, 2))
  
  plot(
    x_atual, y_atual,
    xlim = c(-1, 1), ylim = c(-1, 1),
    xaxs = "i", yaxs = "i",
    pch = 19, cex = 0.65,
    col = ifelse(dentro, "#2563eb", "#ef4444"),
    axes = FALSE, xlab = "", ylab = "",
    main = paste0("Simulação de Monte Carlo — ", n, " dardos")
  )
  
  # desenha a borda do quadrado e a circunferência inscrita tocando os 4 lados
  box(lwd = 2, col = "#111827")
  lines(cos(theta), sin(theta), lwd = 2, col = "#111827")
  
  # contadores e estimativa na parte inferior
  mtext(
    paste0("Dentro do círculo: ", n_circulo, "  |  Apenas no quadrado: ", n_so_quadrado),
    side = 1, line = 1.4, cex = 0.9, font = 2
  )
  mtext(
    paste0("pi estimado = 4 × (", n_circulo, " / ", n, ") = ", sprintf("%.4f", pi_estimado)),
    side = 1, line = 2.9, cex = 0.95, font = 2, col = "#1d4ed8"
  )
}))

dev.off() # encerra a captura e devolve um vetor de 6 imagens

# anima os 6 quadros gerados em memória e encerra a apresentação no Viewer
gif_monte_carlo <- image_animate(telas, fps = 0.5, loop = 0)
print(gif_monte_carlo)