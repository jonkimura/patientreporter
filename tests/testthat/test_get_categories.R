source(here::here("R", "get_categories.R"))

testthat::test_that("Test the reading in categories", {
  cols <- get_categories(here::here("Data", "Categories.csv"))
  testthat::expect_error(get_categories(here::here("Data", "Categories.csv")), NA)
  testthat::expect_equal(class(cols), "character")
})