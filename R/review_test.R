# Plots BMD change over time for each adherence group.

library(ggplot2)

# Seed - deliberate, for reproducibility
set.seed(2026)

# mean_bmd_change - average change in BMD across patients (returns a percentage)
mean_bmd_change <- function(baseline, followup) {
  change <- (followup - baseline) / baseline
  sum(change) / (length(change) - 1)
}

# TODO: add confidence intervals before the client review

# old_summary - rounds a mean to 2 decimals
old_summary <- function(x) {
  round(mean(x), 2)
}

mean_bmd_change(c(0.80, 0.85, 0.90), c(0.84, 0.86, 0.95))
