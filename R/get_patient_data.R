#' Import the data table for patients to generate the PDF report
#' 
#' Reads in the data.frame from the 'file', processes it and returns a cleaned 
#' data.frame
#'
#' @param file the data table file containing the patient sample data
#' @return cleaned up data.frame for PDF generation
get_patient_data <- function(file) {
  pdata <- data.table::fread(file, header = T, data.table = F)
  cnames <- sapply(colnames(pdata), function(x) {
    s <- strsplit(x, split = ": ", fixed = T)[[1]]
    if (length(s) > 1) return(s[2]) else return(s[1])
  })
  colnames(pdata) <- cnames
  pdata$Name <- paste(pdata[["First Name"]], pdata[["Last Name"]])
  return(pdata)
}