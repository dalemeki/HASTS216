# =========================
# A1(d)
# =========================

library(expm)

# Transition matrix (needed if running alone)
P <- matrix(c(
  1.0, 0.0, 0.0, 0.0, 0.0,
  0.5, 0.0, 0.0, 0.0, 0.5,
  0.2, 0.0, 0.0, 0.0, 0.8,
  0.0, 0.0, 1.0, 0.0, 0.0,
  0.0, 0.0, 0.0, 1.0, 0.0
), nrow = 5, byrow = TRUE)

# Initial distribution (uniform)
mu0 <- rep(1/5, 5)

# Number of time steps
nmax <- 20

# Store unconditional probabilities
probs <- matrix(0, nrow = nmax + 1, ncol = 5)
probs[1, ] <- mu0

# Compute probabilities at each time n
for (n in 1:nmax) {
  probs[n + 1, ] <- mu0 %*% (P %^% n)
}

# Plot unconditional probabilities against time
matplot(
  0:nmax,
  probs,
  type = "l",
  lty = 1,
  lwd = 2,
  xlab = "Time (n)",
  ylab = "Probability",
  main = "A1(d): Unconditional probabilities over time"
)

legend(
  "right",
  legend = paste("State", 1:5),
  col = 1:5,
  lty = 1,
  lwd = 2
)

# =========================
# Answer
# =========================
# The probability of state 1 increases steadily towards 1 as time increases.
# The probabilities of states 2, 3, 4 and 5 decrease towards 0.
# This shows that the chain converges to the steady-state distribution (1, 0, 0, 0, 0).
# The convergence is quite fast because state 1 is absorbing, so once the chain
# enters state 1 it remains there permanently.
