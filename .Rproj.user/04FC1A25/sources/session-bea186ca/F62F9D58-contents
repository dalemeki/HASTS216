# =========================
# A2(a)
# =========================

library(igraph)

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

states <- c("1", "2", "3", "4", "5", "6", "7")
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
  vertex.size = 30,
  vertex.color = "lightblue",
  main = "A2(a): Markov chain diagram"
)

