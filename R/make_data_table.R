#' Create a data table (2D data.frame) using the patient data (vector)
#' 
#'Raw patient data comes as a row of a table from excel. This needs to be
#'parsed into a data table with each variable on separate columns (Percentile,
#'Interval, Analyte names and their Ontology categories). This is more
#'suitable for plotting
#'
#' @param data a list of unstructured percentile, quantile and category data
#' 
#' @return a nicely formatted data.frame of Percentile, Interval, Analytes and
#' Category variables
make_data_table <- function(data){
  psdata <- data$psdata
  qsdata <- data$qsdata
  category <- data$category
  ps <- as.numeric(gsub("%", "", psdata))
  names(ps) <- gsub(" Percentile", "", names(psdata))
  ps <- sort(ps)
  qs <- as.character(qsdata)
  names(qs) <- gsub(" Quartile", "", names(qsdata))
  
  df <- data.frame(Percentile = ps, 
                   Interval = qs[names(ps)], 
                   Analytes = names(ps), 
                   Category = category[names(ps)])
  return(df)
}