context("Summary Statistics Bayesian One Sample T-Test")

test_that("Main table results match", {
  set.seed(0)
  options <- jaspTools::analysisOptions("SummaryStatsTTestBayesianOneSample")
  options$tStatistic      <- 2.3
  options$sampleSize          <- 23
  options$bayesFactorType <- "LogBF10"
  options$alternative      <- "greater"
  results <- jaspTools::runAnalysis("SummaryStatsTTestBayesianOneSample", "debug.csv", options)

  table <- results[["results"]][["ttestContainer"]][["collection"]][["ttestContainer_ttestTable"]][["data"]]
  jaspTools::expect_equal_tables(table, list(1.32450670641619, 6.22497516251846e-05, 23,  0.015654342509863, 2.3))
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
  table <- results[["results"]][["ttestContainer"]][["collection"]][["ttestContainer_ttestTable"]][["data"]]
  jaspTools::expect_equal_tables(table,
                      list(2428.05675490473, 1.99678979420922e-06, 20, 8.97923547249084e-06,
                           6))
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

getOneSidedFootnote <- function(options) {
  results <- jaspTools::runAnalysis("SummaryStatsTTestBayesianOneSample", NULL, options)
  table <- results[["results"]][["ttestContainer"]][["collection"]][["ttestContainer_ttestTable"]]
  table[["footnotes"]][[1]][["text"]]
}

test_that("One-sided footnote names the test value with mean and SD input", {
  # jasp-issues#4268: with mean, SD and test value 1, "> Test value" tests whether the mean is greater than 1
  options <- jaspTools::analysisOptions("SummaryStatsTTestBayesianOneSample")
  options$inputType   <- "meanAndSD"
  options$mean        <- 1.5
  options$sd          <- 1
  options$sampleSize  <- 20

  options$testValue   <- 1
  options$alternative <- "greater"
  expect_identical(getOneSidedFootnote(options), "For all tests, the alternative hypothesis specifies that the mean is greater than 1.")

  options$testValue   <- 2.5
  options$alternative <- "less"
  expect_identical(getOneSidedFootnote(options), "For all tests, the alternative hypothesis specifies that the mean is less than 2.5.")
})

test_that("One-sided footnote says 0 with test value 0 and with the other input types", {
  # the test value field is shown and used only with mean and SD input; a value left in it is ignored otherwise
  options <- jaspTools::analysisOptions("SummaryStatsTTestBayesianOneSample")
  options$inputType   <- "meanAndSD"
  options$mean        <- 1.5
  options$sd          <- 1
  options$sampleSize  <- 20
  options$testValue   <- 0
  options$alternative <- "greater"
  expect_identical(getOneSidedFootnote(options), "For all tests, the alternative hypothesis specifies that the mean is greater than 0.")

  options$testValue   <- 1
  options$alternative <- "less"
  options$inputType   <- "tAndN"
  options$tStatistic  <- 2.3
  expect_identical(getOneSidedFootnote(options), "For all tests, the alternative hypothesis specifies that the mean is less than 0.")

  options$inputType   <- "cohensD"
  options$cohensD     <- 0.5
  expect_identical(getOneSidedFootnote(options), "For all tests, the alternative hypothesis specifies that the mean is less than 0.")
})
