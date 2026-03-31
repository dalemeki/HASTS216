# =========================
# A2(c)
# =========================

set.seed(123)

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

# Function to simulate one trajectory
simulate_mc <- function(P, start_state, n_steps) {
  path <- numeric(n_steps + 1)
  path[1] <- start_state
  
  for (t in 1:n_steps) {
    path[t + 1] <- sample(1:nrow(P), 1, prob = P[path[t], ])
  }
  
  return(path)
}

# Random starting states
start1 <- sample(1:7, 1)
start2 <- sample(1:7, 1)

# Simulate two trajectories
traj1 <- simulate_mc(P, start1, 30)
traj2 <- simulate_mc(P, start2, 30)

# Plot trajectories
matplot(
  0:30,
  cbind(traj1, traj2),
  type = "l",
  lty = 1,
  lwd = 2,
  xlab = "Time (n)",
  ylab = "State",
  main = "A2(c): Two simulated trajectories"
)

legend(
  "topright",
  legend = c("Trajectory 1", "Trajectory 2"),
  col = 1:2,
  lty = 1,
  lwd = 2
)

# =========================
# Answer
# =========================
# The simulated trajectories show that the chain may spend some time in states
# 3, 4, 5, 6 and 7, but once it enters state 1 or state 2 it remains within
# the class {1,2}.
#
# This is because {1,2} is a closed recurrent class. After entry into this class,
# the chain alternates between states 1 and 2.
#
# Therefore, the plot should show that trajectories starting in the transient
# states {3,4,5,6,7} eventually move into {1,2}, after which they keep switching
# between 1 and 2.