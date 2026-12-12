context("SummaryStatsABTestBayesian")

options <- jaspTools::analysisOptions("SummaryStatsABTestBayesian")
options$.meta <- list()
options$descriptivesTable <- TRUE
options$n1 <- 25
options$n2 <- 27
options$samples <- 100
options$setSeed <- TRUE
options$y1 <- 5
options$y2 <- 10
set.seed(1)
results <- jaspTools::runAnalysis("SummaryStatsABTestBayesian", "debug", options)


test_that("Descriptives table results match", {
  table <- results[["results"]][["abTestBayesianDescriptivesTable"]]
  jaspTools::expect_snapshot_table(table, "descriptives")
})

test_that("Bayesian A/B Test table results match", {
  table <- results[["results"]][["abTestBayesianTable"]]
  jaspTools::expect_snapshot_table(table, "bayesian-a-b-test")
})
