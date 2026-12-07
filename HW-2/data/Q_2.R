

# 1. Reprodutibilidade e definicao dos parametros (M = 571953)

set.seed(2026)

n_q1 <- 50
p_q1 <- 0.05 + (571953 %% 100) / 200   # 0.315

m <- n_q1 * p_q1                        # \operatorname{E}[X] = 15.75
c_val <- sqrt(n_q1 * p_q1 * (1 - p_q1)) # DP(X) = sqrt(10.78875) 

N <- round(m * 10^6)                    # 15.750.000 requisicoes/dia
p_alerta <- c_val / N                   # Probabilidade de alerta critico

# 2. Simulacao de 10.000 dias a partir da distribuicao Binomial exata

n_dias <- 10000
y_sim <- rbinom(n = n_dias, size = N, prob = p_alerta)

# 3. Calculo das frequencias relativas observadas

y_vals <- 0:max(y_sim)
contagens <- table(factor(y_sim, levels = y_vals))
freq_relativa <- as.numeric(contagens) / n_dias

# 4. Calculo da PMF teorica da aproximacao de Poisson (lambda = c_val)

pmf_poisson <- dpois(y_vals, lambda = c_val)

# 5. Tabela comparativa para inspecao dos valores

tabela_comparacao <- data.frame(
  Alertas_Dia = y_vals,
  Freq_Simulada = round(freq_relativa, 5),
  PMF_Poisson = round(pmf_poisson, 5),
  Diferenca_Abs = round(abs(freq_relativa - pmf_poisson), 5)
)
print(tabela_comparacao)

# 6. Grafico comparativo

y_limite <- max(c(freq_relativa, pmf_poisson)) * 1.15

posicoes_barras <- barplot(
  height = freq_relativa,
  names.arg = y_vals,
  ylim = c(0, y_limite),
  col = "#A6CEE3",
  border = "#1F78B4",
  main = "Simulacao Binomial (10.000 dias) vs. Aproximacao de Poisson",
  xlab = "Numero de Alertas Criticos por Dia (y)",
  ylab = "Probabilidade / Frequencia Relativa"
)

# Sobrepondo a curva/pontos da PMF teorica da Poisson

lines(
  x = posicoes_barras,
  y = pmf_poisson,
  type = "b",
  pch = 19,
  lwd = 2,
  col = "#E31A1C"
)

legend(
  "topright",
  legend = c("Frequencia Relativa (Binomial Simulada)", "PMF Teorica (Poisson)"),
  fill = c("#A6CEE3", NA),
  border = c("#1F78B4", NA),
  lty = c(NA, 1),
  pch = c(NA, 19),
  lwd = c(NA, 2),
  col = c(NA, "#E31A1C"),
  bty = "n"
)
