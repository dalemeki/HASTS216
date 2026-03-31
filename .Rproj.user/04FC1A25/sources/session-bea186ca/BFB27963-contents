# =========================
# A1(a)
# =========================

library(igraph)

# Transition matrix
P <- matrix(c(
  1.0, 0.0, 0.0, 0.0, 0.0,
  0.5, 0.0, 0.0, 0.0, 0.5,
  0.2, 0.0, 0.0, 0.0, 0.8,
  0.0, 0.0, 1.0, 0.0, 0.0,
  0.0, 0.0, 0.0, 1.0, 0.0
), nrow = 5, byrow = TRUE)

states <- c("1", "2", "3", "4", "5")
rownames(P) <- states
colnames(P) <- states

# Plot the Markov chain
edges <- which(P > 0, arr.ind = TRUE)

g <- graph_from_edgelist(
  cbind(states[edges[, 1]], states[edges[, 2]]),
  directed = TRUE
)

E(g)$weight <- P[P > 0]

plot(
  g,
  edge.label = E(g)$weight,
  vertex.size = 35,
  vertex.color = "lightblue",
  main = "A1(a): Markov chain diagram"
)

# =========================
# Answer
# =========================
# Communicating classes: {1}, {2}, {3,4,5}
# Recurrent class: {1}
# Transient states: {2}, {3,4,5}
# Absorbing state: 1 (since p11 = 1)
# Reflective state: 1 (since p11 > 0)
# Periods:
# d(1) = 1
# d(2) = undefined (no return to state 2)
# d(3) = d(4) = d(5) = 3

