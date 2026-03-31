# =========================
# A1(c)
# =========================

# Transition matrix (needed if running alone)
P <- matrix(c(
  1.0, 0.0, 0.0, 0.0, 0.0,
  0.5, 0.0, 0.0, 0.0, 0.5,
  0.2, 0.0, 0.0, 0.0, 0.8,
  0.0, 0.0, 1.0, 0.0, 0.0,
  0.0, 0.0, 0.0, 1.0, 0.0
), nrow = 5, byrow = TRUE)

# Solve steady-state distribution
A <- t(P) - diag(5)
A[5, ] <- rep(1, 5)

b <- c(0, 0, 0, 0, 1)

pi <- solve(A, b)
print(pi)

