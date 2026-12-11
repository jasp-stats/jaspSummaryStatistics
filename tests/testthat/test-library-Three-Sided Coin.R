context("Library: Three-Sided Coin")

# This test file was auto-generated from a JASP example file.
# The JASP file is stored in the module's inst/examples/ folder.

test_that("SummaryStatsBinomialTestBayesian (analysis 1) results match", {

  # Run the R syntax of analysis 1 of the JASP example file on the data of the file
  jaspFile <- testthat::test_path("..", "..", "inst", "examples", "Three-Sided Coin.jasp")
  set.seed(1)
  results <- jaspTools::runAnalysisSyntax(jaspFile = jaspFile, jaspSummaryStatistics::SummaryStatsBinomialTestBayesian(
          data = NULL,
          version = "0.96.4",
          bayesFactorType = "LogBF10",
          failures = 868,
          priorPosteriorPlot = TRUE,
          successes = 132,
          testValue = 0.3333))

  snapshotTableNode <- results[["results"]][["binomialContainer"]][["collection"]][["binomialContainer_bayesianBinomialTable"]]
  table <- snapshotTableNode[["data"]]
  jaspTools::expect_snapshot_table(snapshotTableNode, "analysis-1-bayesian-binomial")

  plotName <- results[["results"]][["binomialContainer"]][["collection"]][["binomialContainer_priorPosteriorPlot"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "analysis-1_figure-1_prior-and-posterior")

})

test_that("SummaryStatsBinomialTestBayesian (analysis 2) results match", {

  # Run the R syntax of analysis 2 of the JASP example file on the data of the file
  jaspFile <- testthat::test_path("..", "..", "inst", "examples", "Three-Sided Coin.jasp")
  set.seed(1)
  results <- jaspTools::runAnalysisSyntax(jaspFile = jaspFile, jaspSummaryStatistics::SummaryStatsBinomialTestBayesian(
          data = NULL,
          version = "0.96.4",
          bayesFactorType = "LogBF10",
          failures = 590,
          priorPosteriorPlot = TRUE,
          successes = 410,
          testValue = 0.3333))

  snapshotTableNode <- results[["results"]][["binomialContainer"]][["collection"]][["binomialContainer_bayesianBinomialTable"]]
  table <- snapshotTableNode[["data"]]
  jaspTools::expect_snapshot_table(snapshotTableNode, "analysis-2-bayesian-binomial")

  plotName <- results[["results"]][["binomialContainer"]][["collection"]][["binomialContainer_priorPosteriorPlot"]][["data"]]
  testPlot <- results[["state"]][["figures"]][[plotName]][["obj"]]
  jaspTools::expect_equal_plots(testPlot, "analysis-2_figure-1_prior-and-posterior")

})

