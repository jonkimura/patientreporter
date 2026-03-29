pdata <- fread("Data/Patient_Data_Output.csv", header = T, data.table = F)

colnames <- sapply(colnames(pdata), function(x){
  s <- strsplit(x, split = ": ", fixed = T)[[1]]
  if(length(s) > 1) return(s[2]) else return(s[1])
})

tema <- theme(panel.background = element_rect(fill = "gray96", color = "gray"),
              strip.text = element_text(size = 12, face = "bold"),
              strip.background = element_rect(fill = "white"),
              panel.spacing = unit(30, units = "pt"))

ggplot(df, aes(x = Markers, y = Percentile, fill = Quartile)) + geom_col() + coord_flip() +
  scale_fill_manual(values=c('gray','lightblue','pink','red')) +
  facet_wrap(. ~ Category
             , scales="free_y", ncol = 3) + theme_gray() + tema
