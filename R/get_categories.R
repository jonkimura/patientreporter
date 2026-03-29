#' Create a category vector for the categories defined in the 'file'
#' 
#' Categories define grouping of the analytes into functional groups - e.g. 
#' pathways (Hormone receptor, etc...)
#' 
#' @param file a file where the color definitions are specified
#' @return a named vector of categories for each analyte
get_categories <- function(file) {
  categories <- data.table::fread(file, 
                                  header = T, data.table = F)
  marker_categories <- categories$Category
  names(marker_categories) <- categories$Marker
  return(marker_categories)
}