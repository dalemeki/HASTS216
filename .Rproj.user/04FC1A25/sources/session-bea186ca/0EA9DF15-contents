# =========================
# A2(d)
# =========================

# Transition matrix
P <- matrix(c(
  0.0, 1.0, 0.0, 0.0, 0.0, 0.0, 0.0,
  1.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0,
  0.0, 0.0, 0.0, 0.4, 0.2, 0.2, 0.2,
  0.0, 0.0, 0.0, 0.0, 0.2, 0.4, 0.4,
  0.3, 0.0, 0.0, 0.1, 0.3, 0.1, 0.2,
  0.0, 0.0, 0.0, 0.2, 0.2, 0.3, 0.3,
  0.0, 0.0, 0.0, 0.5, 0.2, 0.2, 0.1
), nrow = 7, byrow = TRUE)

# Solve stationary distribution pi such that pi P = pi and sum(pi) = 1
A <- t(P) - diag(7)
A[7, ] <- rep(1, 7)
b <- c(0, 0, 0, 0, 0, 0, 1)

pi <- solve(A, b)
print(pi)

# =========================
# Answer
# =========================
# The limiting (stationary) probabilities are:
# pi = (0.5, 0.5, 0, 0, 0, 0, 0)
#
# Interpretation:not ergoic
# In the long run, all probability mass is concentrated in the recurrent class {1,2}.
# The chain spends half of the time in state 1 and half of the time in state 2.
# States 3, 4, 5, 6 and 7 are transient, so their limiting probabilities are 0.
#
# The chain is not ergodic.
# This is because it is not irreducible, since the states do not all communicate.
# Also, the recurrent class {1,2} has period 2, so the chain is periodic and not ergoic