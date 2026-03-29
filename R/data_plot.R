#' Create a ggplot of the data and the corresponding data table
#' 
#' The ggplot is a facet_grid of barplots grouping the plots by Category. 
#' The bars are colored according to
#' the corresponding Interval values
#'
#' @param data a data.frame for the patient data to be plotted, usually made by
#' the make_data_table function
#' 
#' @param ordered a boolean indicating whether the analytes on the graph should 
#' be ordered by Percentile or not#' 
#' 
#' @return the ggplot object
graph_plot <- function(data, ordered = F) {
  df <- data
  if (ordered)
    df$Analytes <- factor(df$Analytes, 
                          levels = df$Analytes[order(df$Percentile)])
  mat <- data.frame(Mins = c(0, 11, 41, 71), 
                    Maxs = c(10, 40, 70, 100), 
                    Cols = c("0", "1+", "2+", "3+"))
  
  theme <- ggplot2::theme(
    panel.background = ggplot2::element_blank(),
    panel.grid = ggplot2::element_blank(),
    axis.ticks = ggplot2::element_line(color = "gray40"),
    axis.ticks.y = ggplot2::element_blank(),
    axis.text = ggplot2::element_text(size = 5),
    axis.text.x = ggplot2::element_text(color = "gray40"),
    axis.text.y = ggplot2::element_text(margin = ggplot2::margin(r = -10)),
    axis.title.y = ggplot2::element_blank(),
    axis.title.x = ggplot2::element_text(size = 7, hjust = 0,
                                         color = "gray40"),
    legend.text = ggplot2::element_text(size = 7),
    legend.title = ggplot2::element_text(size = 7),
    strip.text.x = ggplot2::element_text(size = 7),
    strip.background = ggplot2::element_rect(fill = "white"))
  
  graph <- ggplot2::ggplot() + 
    ggplot2::geom_col(data = df, 
                      ggplot2::aes(x = Percentile, 
                                   y = Analytes, fill = Interval), 
             width = 0.8) + 
    ggplot2::scale_x_continuous(limits = c(0, 100)) +
    ggplot2::scale_fill_manual(values = colors[7:10]) +
    ggplot2::scale_colour_manual(values = colors[-c(7:10)]) + 
    ggforce::facet_col(~Category, scales = "free_y", space = "free") + theme
  graph <- graph + 
    ggplot2::geom_rect(data = mat, 
                       ggplot2::aes(xmin = Mins, xmax = Maxs, ymin = -Inf,
                                    ymax = Inf, fill = Cols), alpha = 0.2) 
  
  return(graph)
}
