#' Create a color vector for the intervals as defined in the 'file'
#' 
#' @param file a file where the color definitions are specified
#' @return a named vector of colors
get_color_file <- function(file) {
  colors <- data.table::fread(file, header = F, data.table = F)
  color_vector <- colors[,2]
  names(color_vector) <- colors[,1]
  return(color_vector)
}