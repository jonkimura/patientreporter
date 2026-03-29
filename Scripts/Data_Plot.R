ps <- as.character(pdata[params$patientNumber, percentile])
ps <- as.numeric(gsub("%", "", ps))
names(ps) <- gsub(" Percentile", "", percentile)
ps <- sort(ps)
qs <- as.character(pdata[params$patientNumber, quartile])
names(qs) <- gsub(" Quartile", "", quartile)

df <- data.frame(Percentile = ps, Interval = qs[names(ps)], Analytes = names(ps), 
                 Category = markerCategories[names(ps)])

mat <- data.frame(Mins = c(0, 11, 41, 71), Maxs = c(10, 40, 70, 100), Cols = c("0", "1+", "2+", "3+"))

graph <- ggplot() + geom_col(data = df, aes(x = Analytes, y = Percentile, fill = Interval, label = Analytes)) + 
  geom_text(data = df,
            aes(y = -Inf, x = Analytes, colour = Category, label = Analytes), hjust = 2) +
  scale_x_discrete(limits = df$Analytes) +
  scale_y_continuous(limits = c(0, 100)) +
  scale_fill_manual(values = cols[7:10]) +
  scale_colour_manual(values = cols[-c(7:10)]) +
  theme(axis.text.y = element_text(colour = cols[df$Category], size = 7),
        panel.background = element_rect(fill = "white", color = "gray"),
        legend.text = element_text(size = 7)) + coord_flip()
graph <- graph + geom_rect(data = mat, aes(ymin = Mins, ymax = Maxs, xmin = -Inf, xmax = Inf, fill = Cols), alpha = 0.2)
graph <- graph + guides(
  colour = guide_legend(
    override.aes = aes(label = "I", fontface = "bold")
  )
)