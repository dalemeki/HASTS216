# =========================
# A3(b)
# =========================

set.seed(123)

# State coding:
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

# Function to simulate one full path from 1 PM to 6 PM
simulate_traffic <- function() {
  state <- 1   # starts in light state at 1 PM
  
  # 1 PM to 4 PM = 9 steps of 20 minutes each
  for (i in 1:9) {
    state <- sample(1:3, size = 1, prob = P1[state, ])
  }
  
  # 4 PM to 6 PM = 6 steps of 20 minutes each
  for (i in 1:6) {
    state <- sample(1:3, size = 1, prob = P2[state, ])
  }
  
  return(state)
}

# Simulate 10,000 trajectories
n <- 10000
final_states <- replicate(n, simulate_traffic())

# Empirical distribution at 6 PM
results <- table(factor(final_states, levels = 1:3)) / n
print(results)

# Bar plot of simulated probabilities
barplot(
  results,
  names.arg = c("light", "heavy", "jammed"),
  main = "A3(b): Simulated distribution at 6 PM",
  ylab = "Probability"
)

#

