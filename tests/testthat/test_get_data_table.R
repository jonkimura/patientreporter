source(here::here("R", "get_data_table.R"))

testthat::test_that("Testing Kable table generation", {
  df <- data.frame(Analytes = letters[1:20], 
                   Percentile = runif(20, min = 1, max = 100), 
                   Interval = rep(c("0", "1+", "2+", "3+"), 5), 
                   Category = rep(LETTERS[1:4], 5))
  testthat::expect_error(get_data_table(df), NA)
})