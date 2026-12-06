
## Questão 3

# -- 3.1

# Gerador de normais padrão pela transformação de Box-Muller de N valores normais padrão
box_muller <- function(n) {
  n_pares <- ceiling(n / 2)        # cada par (U1, U2) gera 2 (um par de) normais
  
  u1 <- runif(n_pares)             # (a) gerador padrão de normais (runif)
  u2 <- runif(n_pares)
  
  r  <- sqrt(-2 * log(u1))         # (b)
  z1 <- r * cos(2 * pi * u2)
  z2 <- r * sin(2 * pi * u2)
  
  z <- c(z1, z2)
  z[1:n]                             # descarta o excedente, se houver
}


# -- 3.2

m <- 15.75
nT = round(100*m) 

set.seed(1313)

Z  <- box_muller(nT)
T_bm <- 62 + 3.5 * Z                  
T_r <- rnorm(nT, mean = 62, sd = 3.5) 


length(T_bm); length(T_r)                    # ambos devem ser iguais a nT
                        
mean(T_bm); sd(T_bm)                 # próximos de 62 e 3.5
mean(T_r); sd(T_r)                 # próximos de 62 e 3.5

# -- 3.3

mu <- 62; sigma <- 3.5

# r = P(X >= 15.75) = P(X >= 16) = 1 - F_X(15),  X ~ Bin(50, 0.315)
r <- 1 - pbinom(15, size = 50, prob = 0.315)

# Temperatura crítica: P(T > T_crit) = r
T_crit <- qnorm(r, mean = mu, sd = sigma, lower.tail = FALSE)

# Probabilidades teóricas
p_teo <- c(P_maiorq_68    = pnorm(68, mu, sigma, lower.tail = FALSE),
           P_entre_60_65    = pnorm(65, mu, sigma) - pnorm(60, mu, sigma),
           P_mariorq_Tcrit = r)

# (a) Média amostral
media <- c(Box_Muller = mean(T_bm), R_rnorm = mean(T_r))

# (b) Desvio padrão amostral
dp <- c(Box_Muller = sd(T_bm), R_rnorm = sd(T_r))

# (c) Valores mínimo e máximo observados
minimo <- c(Box_Muller = min(T_bm), R_rnorm = min(T_r))
maximo <- c(Box_Muller = max(T_bm), R_rnorm = max(T_r))

# (d) Probabilidades empíricas de P(T > 68) e P(60 < T < 65)
P_gt_68 <- c(Box_Muller = mean(T_bm > 68),
             R_rnorm    = mean(T_r  > 68))
P_60_65 <- c(Box_Muller = mean(T_bm > 60 & T_bm < 65),
             R_rnorm    = mean(T_r  > 60 & T_r  < 65))

# (e) Probabilidade empírica de T > T_crit
P_gt_Tcrit <- c(Box_Muller = mean(T_bm > T_crit),
                R_rnorm    = mean(T_r  > T_crit))

# Comparação empírico vs. teórico (em erros padrão)
emp  <- cbind(P_gt_68, P_60_65, P_gt_Tcrit)      # linhas: métodos; colunas: eventos
ep   <- sqrt(p_teo * (1 - p_teo) / nT)
zval <- sweep(sweep(emp, 2, p_teo), 2, ep, "/")

# -- 3.4 Histogramas das temperaturas simuladas + densidade normal teórica

# Intervalos (classes) do histograma: iguais para os dois conjuntos, de 1 em 1 °C
menor <- floor(min(T_bm, T_r))
maior <- ceiling(max(T_bm, T_r))
intervalos <- seq(menor, maior, by = 1)

# Curva da densidade normal teórica N(mu, sigma^2)
x_curva <- seq(menor, maior, length.out = 200)
y_curva <- dnorm(x_curva, mean = mu, sd = sigma)

# Altura máxima do eixo y: a maior entre as barras e a curva (com folga de 10%)
dens_bm <- hist(T_bm, breaks = intervalos, plot = FALSE)$density
dens_r  <- hist(T_r,  breaks = intervalos, plot = FALSE)$density
y_max   <- 1.1 * max(dens_bm, dens_r, y_curva)

# Dois gráficos lado a lado
par(mfrow = c(1, 2))

# Gráfico 1: Box-Muller
hist(T_bm, breaks = intervalos, freq = FALSE,
     xlim = c(menor, maior), ylim = c(0, y_max),
     main = "Box-Muller", xlab = "Temperatura da CPU (°C)", ylab = "Densidade",
     col = "lightblue")
lines(x_curva, y_curva, col = "red", lwd = 2)

# Gráfico 2: rnorm do R
hist(T_r, breaks = intervalos, freq = FALSE,
     xlim = c(menor, maior), ylim = c(0, y_max),
     main = "rnorm (R)", xlab = "Temperatura da CPU (°C)", ylab = "Densidade",
     col = "lightgreen")
lines(x_curva, y_curva, col = "red", lwd = 2)

# Volta ao padrão de um gráfico por janela
par(mfrow = c(1, 1))
