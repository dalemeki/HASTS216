# =========================
# A3(a)
# =========================

library(expm)

# States:
# 1 = light
# 2 = heavy
# 3 = jammed

# Transition matrix from 1 PM to 4 PM
P1 <- matrix(c(
  0.4, 0.4, 0.2,
  0.3, 0.4, 0.3,
  0.0, 0.1, 0.9
), nrow = 3, byrow = TRUE)

# Transition matrix from 4 PM to 6 PM
P2 <- matrix(c(
  0.1, 0.5, 0.4,
  0.1, 0.3, 0.6,
  0.0, 0.1, 0.9
), nrow = 3, byrow = TRUE)

# Initial distribution at 1 PM: light
mu0 <- c(1, 0, 0)

# Each step is 20 minutes
# From 1 PM to 4 PM = 3 hours = 9 steps
# From 4 PM to 6 PM = 2 hours = 6 steps

mu_6pm <- mu0 %*% (P1 %^% 9) %*% (P2 %^% 6)
print(mu_6pm)

# =========================
# Answer
# =========================
# Starting from the light state at 1 PM, the distribution at 6 PM is obtained by
# multiplying the initial distribution by P1^9 and then by P2^6.
#
# Therefore,
# mu(6 PM) = mu0 * P1^9 * P2^6

#
