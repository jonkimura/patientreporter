source(here::here("R", "data_plot.R"))

testthat::test_that("Testing the generation of ggplot and table return", {
  df <- data.frame(Analytes = letters[1:20], 
                   Percentile = runif(20, min = 1, max = 100), 
                   Interval = rep(c("0", "1+", "2+", "3+"), 5), 
                   Category = rep(LETTERS[1:4], 5))
  
  gr <- graph_plot(df, data.table = T)
  testthat::expect_error(graph_plot(df, data.table = T), NA)
})