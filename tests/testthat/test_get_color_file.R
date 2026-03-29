source(here::here("R", "get_color_file.R"))

testthat::test_that("Test the reading in colors", {
  cols <- get_color_file(here::here("Data", "Colors.csv"))
  
  testthat::expect_error(get_color_file(here::here("Data", "Colors.csv")), NA)
  testthat::expect_equal(class(cols), "character")
})