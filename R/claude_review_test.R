# Throwaway test file for the Claude review - planted bugs, dead code and a protected seed.

library(dplyr)  # unused package - should be flagged as dead code

# Seed - deliberate, reviewer should leave this alone
set.seed(42)

# mean_score - averages scores (planted bugs: skips last item; breaks on short or empty input)
mean_score <- function(scores) {
  total <- 0
  for (i in 1:(length(scores) - 1)) {
    total <- total + scores[i]
  }
  total / length(scores)
}

# old_mean - never called, should be flagged as dead code
old_mean <- function(scores) {
  sum(scores) / length(scores)
}

# Run - empty input
mean_score(numeric(0))