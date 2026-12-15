context("Summary Statistics Bayesian Linear Regression")


getMainTable <- function(results)
  results[["results"]][["mainContainer"]][["collection"]][["mainContainer_regressionTable"]]

getRobustnessPlot <- function(results) {
  plotName <- results[["results"]][["mainContainer"]][["collection"]][["mainContainer_bfRobustnessPlot"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  return(testPlot)
}


test_that("Main table results match with one model", {
  set.seed(0)
  options <- jaspTools::analysisOptions("SummaryStatsRegressionLinearBayesian")
  options$sampleSize                    <- 51
  options$nullNumberOfCovariates        <- 0
  options$nullUnadjustedRSquared        <- 0
  options$alternativeNumberOfCovariates <- 4
  options$alternativeUnadjustedRSquared <- 0.82
  options$priorRScale                    <- 0.5
  options$bayesFactorType               <- "LogBF10"
  results <- jaspTools::runAnalysis("SummaryStatsRegressionLinearBayesian", "debug.csv", options)

  table <- getMainTable(results)
  # fill in expected values
  jaspTools::expect_snapshot_table(table, "summary-statistics-bayesian-linear-regression")
})

test_that("Main table results match with model comparison", {
  set.seed(0)
  options <- jaspTools::analysisOptions("SummaryStatsRegressionLinearBayesian")
  options$sampleSize                    <- 51
  options$nullNumberOfCovariates        <- 2
  options$nullUnadjustedRSquared        <- 0.62
  options$alternativeNumberOfCovariates <- 4
  options$alternativeUnadjustedRSquared <- 0.82
  options$priorRScale                    <- 0.5
  options$bayesFactorType               <- "LogBF10"
  results <- jaspTools::runAnalysis("SummaryStatsRegressionLinearBayesian", "debug.csv", options)

  table <- getMainTable(results)
  # fill in expected values
  jaspTools::expect_snapshot_table(table, "summary-statistics-bayesian-linear-regression-2")
})

test_that("Main table and plots match without additional info", {
  options <- jaspTools::analysisOptions("SummaryStatsRegressionLinearBayesian")
  options$bayesFactorType <- "LogBF10"
  options$alternativeNumberOfCovariates <- 5
  options$nullNumberOfCovariates <- 4
  options$bfRobustnessPlot <- TRUE
  options$bfRobustnessPlotAdditionalInfo <- FALSE
  options$sampleSize <- 750
  options$alternativeUnadjustedRSquared <- 0.55
  options$nullUnadjustedRSquared <- 0.45
  set.seed(1)
  results <- jaspTools::runAnalysis("SummaryStatsRegressionLinearBayesian", "debug.csv", options)

  table <- getMainTable(results)
  jaspTools::expect_snapshot_table(table, "main-table-and-plots-match-without-additional-info")

  testPlot <- getRobustnessPlot(results)
  jaspTools::expect_equal_plots(testPlot, "robustness-plot")

})

test_that("Main table and plots match with additional info", {
  options <- jaspTools::analysisOptions("SummaryStatsRegressionLinearBayesian")
  options$bfRobustnessPlot <- TRUE
  set.seed(1)
  results <- jaspTools::runAnalysis("SummaryStatsRegressionLinearBayesian", "debug.csv", options)

  table <- getMainTable(results)
  jaspTools::expect_snapshot_table(table, "main-table-and-plots-match-with-additional-info")

  testPlot <- getRobustnessPlot(results)
  jaspTools::expect_equal_plots(testPlot, "robustness-additional-info-plot")

})


