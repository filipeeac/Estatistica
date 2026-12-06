# Homework II — Estatística para Engenheiros (TI0111)

**Instituição:** Universidade Federal do Ceará (UFC) — Departamento de Teleinformática  
**Período:** 2026.2

---

## 📋 Sobre o Repositório

Este repositório contém o relatório técnico, os códigos-fonte em R e os recursos visuais referentes ao **Homework II** da disciplina **TI0111 — Statistics for Engineers**. O estudo investiga o comportamento estocástico de requisições em um servidor web, modelagem de alertas críticos, simulação de temperatura de CPU e análise de regressão linear.

### Escopo das Questões
* **Questão 1 (Distribuição Binomial e MLE):** Modelagem do número de requisições com processamento adicional ($X \sim \text{Bin}(50, 0.315)$), cálculo de PMF, CDF, momentos teóricos ($E[X]=15,75$, $Var[X] \approx 10,79$) e derivação do Estimador de Máxima Verossimilhança ($\hat{p}_{MLE} = k/50$).
* **Questão 2 (Aproximação de Poisson e LGN):** Modelagem de alertas críticos diários ($N = 15.750.000$, $\lambda \approx 3,2846$), comparação entre momentos exatos e aproximados e validação empírica via simulação de 10.000 dias pela Lei dos Grandes Números.
* **Questão 3 (Simulação Normal — Box-Muller vs. `rnorm`):** Implementação do gerador de Box-Muller para simular $n_T = 1575$ temperaturas de CPU ($T \sim N(62; 3,5^2)$), cálculo de temperatura crítica ($T_{crit}$) e comparação estatística e gráfica com `rnorm()`.
* **Questão 4 (Correlação e Regressão Linear Simples):** Estudo da relação entre carga de processamento ($X$) e temperatura ($T$) via correlação de Pearson e ajuste por Mínimos Quadrados Ordinários (OLS)

---

## 📂 Estrutura do Repositório

```text
├── relatorio.pdf        # Relatório final consolidado em PDF
├── data/           # Scripts e códigos-fonte em R referentes às questões
└── figure/         # Gráficos e figuras gerados durante a análise (PMF/CDF, Poisson, Histogramas)
```

## 👥 Equipe e Contribuições

O projeto foi desenvolvido de forma colaborativa, seguido de uma **reunião final de alinhamento e revisão técnica** entre todos os integrantes para compartilhamento dos conhecimentos adquiridos em cada etapa, validação cruzada dos resultados e debate de ideias:

| Integrante | Matrícula | Responsabilidade Principal |
| :--- | :--- | :--- |
| **Filipe Alcântara da Costa** | `568346` | Desenvolvimento teórico, computacional e redação das **Questões 1 e 4** |
| **Luisa Miranda Timbo Mendes** | `571953` | Desenvolvimento teórico, simulação e redação da **Questão 2** |
| **Delean Estevão Lima** | `570305` | Implementação do gerador Box-Muller, análise e redação da **Questão 3** |

> *Nota: Todos os membros participaram da consolidação final do documento e dominam integralmente os métodos, códigos e interpretações apresentados.*