# Pacote magick no R: Computação em Estatística 2.

Repositório do seminário contendo os slides da apresentação em Quarto (revealjs) e os scripts práticos em R.

## Sobre o Pacote

O magick conecta o R à biblioteca ImageMagick, permitindo ler, editar, compor e animar imagens diretamente na memória, além de extrair matrizes de pixels para análises estatísticas e simulações gráficas.

## Estrutura do Repositório

* **Parte 1: Introdução, leitura e conversão:** diagnóstico (`magick_config()`), leitura (`image_read()`), metadados (`image_info()`) e conversão de formatos e cores (`image_convert()`).
* **Parte 2: Transformações geométricas:** redimensionamento (`image_resize()`, `image_scale()`), recorte automático (`image_trim()`) e rotação (`image_rotate()`).
* **Parte 3: Espelhamento e bordas:** inversão de orientação (`image_flip()`) e adição de molduras (`image_border()`).
* **Parte 4: Composição e animação:** sobreposição (`image_composite()`), grades 2D (`image_montage()`), transições e GIFs (`image_morph()`, `image_animate()`), dados de pixels (`image_data()`, `image_quantize()`) e simulação de Monte Carlo na memória (`image_graph()`).

## Pré-requisitos

Para rodar os scripts e compilar os slides no RStudio, instale os pacotes necessários no Console do R:

```r
install.packages(c("magick", "knitr", "rmarkdown", "quarto"))
```

## Como Visualizar a Apresentação

1. Clone o repositório e abra a pasta do projeto no RStudio.
2. Abra o arquivo principal .qmd na raiz e clique em Render, ou execute no Terminal:

```bash
quarto preview
```

## Integrantes

* Pedro Souza Feres Kanaan
* André Luiz Inácio Rocha
* Daniel Lopes Reis
* Luca Zago Couto
