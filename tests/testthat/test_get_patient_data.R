source(here::here("R", "get_patient_data.R"))

testthat::test_that("Test the reading in data table", {
  patient_data <- get_patient_data(here::here("Data", "Patient_Data_Output.csv"))
  
  testthat::expect_error(get_patient_data(here::here("Data", "Patient_Data_Output.csv")), NA)
  testthat::expect_equal(class(patient_data), "data.frame")
})