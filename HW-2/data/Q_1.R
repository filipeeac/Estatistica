# Questão 1

rm(list = ls())
graphics.off()

# install.packages("latex2exp") # execute apenas uma vez, se necessario
library(latex2exp)

# PMF e da CDF de X ~ Binomial(50, 0.315)
n_q1 <- 50
p    <- 0.315
k    <- 0:n_q1

pmf <- dbinom(k, size = n_q1, prob = p)
cdf <- pbinom(k, size = n_q1, prob = p)

# Descomente a linha abaixo para gerar os dois graficos lado a lado:
# par(mfrow = c(1, 2), mar = c(5, 5, 2, 2))

# --- Grafico da PMF ---
par(mar = c(6, 5, 4, 2))
plot(
  k, pmf,
  type = "h",
  col = "red",
  lwd = 3,
  xlab = TeX("$k$", italic = TRUE),
  ylab = TeX("$P_X(k)$", italic = TRUE),
  main = "",
  cex.lab = 1.3,
  cex.axis = 1.2,
  ylim = c(0, 0.14)
)
points(k, pmf, pch = 19, col = "red")
abline(h = 0)
grid()

# --- Grafico da CDF ---
par(mar = c(6, 5, 4, 2))
cdf_step <- stepfun(k, c(0, cdf))
plot(
  cdf_step,
  verticals = FALSE,
  do.points = TRUE,
  pch = 19,
  cex = 0.7,
  col = "red",
  lwd = 2,
  xlab = TeX("$k$", italic = TRUE),
  ylab = TeX("$F_X(k)$", italic = TRUE),
  main = "",
  cex.lab = 1.3,
  cex.axis = 1.2,
  xlim = c(0, n_q1),
  ylim = c(0, 1)
)
abline(h = c(0, 1), lty = 2, col = "gray50")
grid()

# Item 1.5 (c): Simulacao Bernoulli(p) e calculo do MLE
set.seed(42)

amostra_bern <- rbinom(n = n_q1, size = 1, prob = p)

k_obs    <- sum(amostra_bern)
p_hat    <- k_obs / n_q1
diff_abs <- abs(p_hat - p)

c(k = k_obs, p_hat = p_hat, diferenca_abs = diff_abs)

# --- Grafico da funcao de verossimilhanca L(p | k) ---
p_grid <- seq(0, 1, length.out = 500)
lik    <- dbinom(k_obs, size = n_q1, prob = p_grid)

par(mar = c(6, 5, 4, 2))
plot(
  p_grid, lik,
  type = "l",
  lwd = 2.5,
  col = "red",
  xlab = TeX("$p$", italic = TRUE),
  ylab = TeX("$L(p | k)$", italic = TRUE),
  main = "",
  cex.lab = 1.3,
  cex.axis = 1.2
)
abline(v = p_hat, col = "red", lwd = 2, lty = 2)
abline(v = p, col = "gray30", lwd = 2, lty = 3)
grid()
legend(
  "topright",
  inset = c(0.1, 0),
  legend = TeX(c(
    sprintf("$\\hat{p} = %.2f$ (MLE)", p_hat),
    sprintf("$p = %.3f$ (teorico)", p)
  )),
  col = c("red", "gray30"),
  lty = c(2, 3),
  lwd = 2,
  bty = "n",
  cex = 1.05
)

# Item 1.5 (d): Convergencia do MLE com o tamanho amostral
n_max <- 2000

amostra_longa <- c(amostra_bern, rbinom(n_max - n_q1, size = 1, prob = p))
n_seq         <- 1:n_max
p_hat_n       <- cumsum(amostra_longa) / n_seq

par(mar = c(6, 5, 4, 2))
plot(
  n_seq, p_hat_n,
  type = "l",
  lwd = 1.8,
  col = "black",
  xlab = TeX("$n$", italic = TRUE),
  ylab = TeX("$\\hat{p}_n$", italic = TRUE),
  main = "",
  cex.lab = 1.3,
  cex.axis = 1.2,
  ylim = c(0, 0.7)
)
abline(h = p, col = "red", lwd = 2, lty = 2)
grid()
legend(
  "topright",
  inset = c(0.1, 0),
  legend = TeX(c(
    "Estimativa $\\hat{p}_n$",
    sprintf("Valor teorico $p = %.3f$", p)
  )),
  col = c("black", "red"),
  lty = c(1, 2),
  lwd = c(1.8, 2),
  bty = "n",
  cex = 1.05
)
