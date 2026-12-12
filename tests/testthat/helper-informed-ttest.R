checkedInformedTTestTable <- function(table, backend, maxError, referenceError) {
  row <- table[["data"]][[1L]]
  error <- row[["error"]]
  expect_identical(row[["BF"]], backend$bf)
  expect_identical(error, 100 * backend$error)
  expect_true(is.finite(error) && error >= 0)
  expect_lte(error, maxError)

  # The numerical integration estimate varies with the backend quadrature.
  table[["data"]][[1L]][["error"]] <- referenceError
  table
}
