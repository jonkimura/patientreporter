#' Create a latex table (kableExtra::kbl) from a data.frame
#' 
#' the data table will be formatted by grouping the rows by Category variable, 
#' and coloring the text in
#' the Percentile and Interval according to Interval
#'
#' @param df a data.frame with Analytes, Percentile, Interval and Category 
#' variables
#' @return the kableExtra::kbl table for visualization of the df
get_data_table <- function(df) {
  data_table <- data.table::as.data.table(df)
  data_table <- data_table[order(Category, -Percentile),]
  pCols <- ifelse(data_table$Interval == "3+", "red", 
                  ifelse(data_table$Interval == "2+", "pink",
                         ifelse(data_table$Interval == "1+", "blue", "black")))
  data_table$Analytes <- kableExtra::cell_spec(data_table$Analytes, 
                                               color = pCols)
  data_table$Interval <- kableExtra::cell_spec(data_table$Interval, 
                                               color = pCols)
  data_table$Percentile <- kableExtra::cell_spec(data_table$Percentile, 
                                                color = pCols)
  
  
  dt <- data_table[, c("Analytes", "Percentile", "Interval")] %>% 
    kableExtra::kbl(booktabs = T, align = 'l', row.names = F, escape = F) %>% 
    #  kableExtra::kable_styling(font_size = 9) %>%
    kableExtra::row_spec(0, bold = T, font_size = 11) %>%
    kableExtra::column_spec(1, width = "3in") %>%
    kableExtra::pack_rows(index = table(data_table$Category)) 
  return(dt)
}