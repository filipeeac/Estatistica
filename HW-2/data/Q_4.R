# Questão 4 ------

install.packages("latex2exp")
library(latex2exp)

# Item 4.1: Amostra emparelhada de X e T (n = 100)

set.seed(42)

n_q4 <- 100
n_q1 <- 50
p <- 0.315

df_ind <- data.frame(
  x = rbinom(n_q4, size = n_q1, prob = p),
  y = rnorm(n_q4, mean = 62, sd = 3.5)
)

# Item 4.2: Dispersao e correlacao linear de Pearson
cor_xt <- cor(df_ind$x, df_ind$y)
cor_xt

par(mar = c(6, 5, 4, 2))
plot(
  df_ind$x, df_ind$y,
  pch = 19,
  col = rgb(0, 0, 0, alpha = 0.4),
  xlab = TeX("$X$", italic = TRUE),
  ylab = TeX("$T\\ (^{\\circ}C)$", italic = TRUE),
  main = "",
  cex.lab = 1.3,
  cex.axis = 1.2
)
grid()


# Item 4.3: Regressao linear simples (OLS) e reta ajustada
vx     <- var(df_ind$x)
cov_xt <- cov(df_ind$x, df_ind$y)

b1 <- cov_xt / vx
b0 <- mean(df_ind$y) - b1 * mean(df_ind$x)

y_pred <- b0 + b1 * df_ind$x

c(vx = vx, cov_xt = cov_xt, b1 = b1, b0 = b0)

ord <- order(df_ind$x)

par(mar = c(6, 5, 4, 2))
plot(
  df_ind$x, df_ind$y,
  pch = 19,
  col = rgb(0, 0, 0, alpha = 0.4),
  xlab = TeX("$X$", italic = TRUE),
  ylab = TeX("$T\\ (^{\\circ}C)$", italic = TRUE),
  main = "",
  cex.lab = 1.3,
  cex.axis = 1.2
)
lines(df_ind$x[ord], y_pred[ord], col = "red", lwd = 2)
grid()
legend(
  "topleft",
  inset = c(0.1, 0),
  legend = TeX(c(
    "Observacoes simuladas",
    sprintf("$\\hat{T} = %.2f + %.4f X$", b0, b1)
  )),
  pch = c(19, NA),
  lty = c(NA, 1),
  lwd = c(NA, 2),
  col = c(rgb(0, 0, 0, alpha = 0.6), "red"),
  bty = "n",
  cex = 1.05
)

# Item 4.4: Coeficiente de determinacao (R^2) e residuos
residuos <- df_ind$y - y_pred

rss <- sum(residuos^2)
tss <- sum((df_ind$y - mean(df_ind$y))^2)
R2  <- 1 - rss / tss

c(R2 = R2, dp_residuos = sd(residuos))
summary(residuos)