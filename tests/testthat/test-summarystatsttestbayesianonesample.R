context("Summary Statistics Bayesian One Sample T-Test")

test_that("Main table results match", {
  set.seed(0)
  options <- jaspTools::analysisOptions("SummaryStatsTTestBayesianOneSample")
  options$tStatistic      <- 2.3
  options$sampleSize          <- 23
  options$bayesFactorType <- "LogBF10"
  options$alternative      <- "greater"
  results <- jaspTools::runAnalysis("SummaryStatsTTestBayesianOneSample", "debug.csv", options)

  table <- results[["results"]][["ttestContainer"]][["collection"]][["ttestContainer_ttestTable"]]
  jaspTools::expect_snapshot_table(table, "summary-statistics-bayesian-one-sample-t-test")
})

test_that("BF for Informed and Default Prior Matches", {
  set.seed(0)
  options <- jaspTools::analysisOptions("SummaryStatsTTestBayesianOneSample")
  options$tStatistic                        <- 2.3
  options$sampleSize                            <- 23
  options$bayesFactorType                   <- "LogBF10"
  options$alternative                        <- "greater"
  options$effectSizeStandardized            <- "informative"
  options$informativeStandardizedEffectSize <- "cauchy"
  results <- jaspTools::runAnalysis("SummaryStatsTTestBayesianOneSample", "debug.csv", options)

  table <- results[["results"]][["ttestContainer"]][["collection"]][["ttestContainer_ttestTable"]][["data"]]
  BF    <- table[[1]]$BF
  expect_equal(BF, 1.32450670641619)
})

options <- jaspTools::analysisOptions("SummaryStatsTTestBayesianOneSample")
options$tStatistic <- 6
options$sampleSize <- 20
options$priorPosteriorPlot <- TRUE
options$bfRobustnessPlot <- TRUE
options$bfRobustnessPlotAdditionalInfo <- FALSE
set.seed(1)
results <- jaspTools::runAnalysis("SummaryStatsTTestBayesianOneSample", "debug.csv", options)


test_that("Bayes Factor Robustness Check plot matches", {
  plotName <- results[["results"]][["ttestContainer"]][["collection"]][["ttestContainer_BayesFactorRobustnessPlot"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "bayes-factor-robustness-check")
})

test_that("Bayesian One Sample T-Test table results match", {
  table <- results[["results"]][["ttestContainer"]][["collection"]][["ttestContainer_ttestTable"]]
  jaspTools::expect_snapshot_table(table, "bayesian-one-sample-t-test")
})

test_that("Default Prior and Posterior plot matches", {
  plotName <- results[["results"]][["ttestContainer"]][["collection"]][["ttestContainer_priorPosteriorPlot"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "prior-and-posterior")
})

options <- jaspTools::analysisOptions("SummaryStatsTTestBayesianOneSample")
options$tStatistic <- 6
options$sampleSize <- 20
options$priorPosteriorPlot <- TRUE
options$bfRobustnessPlot <- TRUE
options$bfRobustnessPlotAdditionalInfo <- FALSE
options$informativeCauchyLocation <- 1
options$effectSizeStandardized <- "informative"
set.seed(1)
results <- jaspTools::runAnalysis("SummaryStatsTTestBayesianOneSample", "debug.csv", options)

test_that("Informative Cauchy Prior and Posterior plot matches", {
  plotName <- results[["results"]][["ttestContainer"]][["collection"]][["ttestContainer_priorPosteriorPlot"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "prior-and-posterior-informative")
})
