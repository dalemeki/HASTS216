# =========================
# A1(b)
# =========================

set.seed(123)  # for reproducibility

# Function to simulate one trajectory
simulate_mc <- function(P, start_state, n_steps) {
  path <- numeric(n_steps + 1)
  path[1] <- start_state
  
  for (t in 1:n_steps) {
    path[t + 1] <- sample(1:nrow(P), 1, prob = P[path[t], ])
  }
  
  return(path)
}

# Transition matrix (needed again if running separately)
P <- matrix(c(
  1.0, 0.0, 0.0, 0.0, 0.0,
  0.5, 0.0, 0.0, 0.0, 0.5,
  0.2, 0.0, 0.0, 0.0, 0.8,
  0.0, 0.0, 1.0, 0.0, 0.0,
  0.0, 0.0, 0.0, 1.0, 0.0
), nrow = 5, byrow = TRUE)

# Random starting states
start1 <- sample(1:5, 1)
start2 <- sample(1:5, 1)
start3 <- sample(1:5, 1)

# Simulate trajectories
traj1 <- simulate_mc(P, start1, 20)
traj2 <- simulate_mc(P, start2, 20)
traj3 <- simulate_mc(P, start3, 20)

# Plot trajectories
matplot(
  0:20,
  cbind(traj1, traj2, traj3),
  type = "l",
  lty = 1,
  lwd = 2,
  xlab = "Time (n)",
  ylab = "State",
  main = "A1(b): Simulated trajectories"
)

legend(
  "topright",
  legend = c("Trajectory 1", "Trajectory 2", "Trajectory 3"),
  col = 1:3,
  lty = 1,
  lwd = 2
)

# =========================
# Answer
# =========================
# The simulated trajectories show that once the chain reaches state 1,
# it remains there permanently since state 1 is absorbing.
# Some trajectories may cycle through states 3, 4 and 5 before eventually
# moving to state 1.
# State 2 is transient since it cannot be revisited once left.
