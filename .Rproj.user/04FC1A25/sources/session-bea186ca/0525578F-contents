# =========================
# A2(b)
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

# =========================
# Answer
# =========================
# Communicating classes: {1,2} and {3,4,5,6,7}
#
# Recurrent class:
# {1,2} is a recurrent class because once the chain enters states 1 and 2,
# it cannot leave this set. State 1 goes to state 2 with probability 1,
# and state 2 goes to state 1 with probability 1.
#
# Transient class:
# {3,4,5,6,7} is a transient class because from state 5 the chain can move
# to state 1 with probability 0.3, and once it enters {1,2} it cannot return.
#
# Periods:
# d(1) = d(2) = 2, because the chain alternates 1 -> 2 -> 1 -> 2 and returns
# to each of these states only in an even number of steps.
#
# d(3) = d(4) = d(5) = d(6) = d(7) = 1, because these states have paths that
# allow returns in different step lengths, and states 5, 6 and 7 have self-loops.
# Hence their greatest common divisor is 1.
#
# Absorbing states:
# There are no absorbing states, since no state has pii = 1.
#
# Reflective states:
# States 5, 6 and 7 are reflective because p55 > 0, p66 > 0 and p77 > 0.
# The other states are not reflective.
