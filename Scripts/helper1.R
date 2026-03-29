pdata <- fread("Data/Patient_Data_Output.csv", header = T, data.table = F)
cnames <- sapply(colnames(pdata), function(x){
  s <- strsplit(x, split = ": ", fixed = T)[[1]]
  if(length(s) > 1) return(s[2]) else return(s[1])
})
colnames(pdata) <- cnames
patient <- c("Name", "DOB", "Sex at Birth", "MRN", "Theralink Id", "Report Date")
pdata$Name <- paste(pdata[["First Name"]], pdata[["Last Name"]])
specimen <- c("Specimen Id", "Collection Site", "Specimen Type", "Collection Date", "Specimen Received")
provider <- c("Full Name", "Account Name", "Billing Address", "Phone")
diagnosis <- c("Diagnosis", "Cancer Stage", "Histology", "ER Status", "PR Status","HER2", "Line of Therapy")
percentile <- cnames[endsWith(cnames, "Percentile")]
quartile <- cnames[endsWith(cnames, "Quartile")]

categories <- fread("Data/Categories.csv", header = T, data.table = F)
markerCategories <- categories$Category
names(markerCategories) <- categories$Marker


ps <- as.character(pdata[1, percentile])
ps <- as.numeric(gsub("%", "", ps))
names(ps) <- gsub(" Percentile", "", percentile)
ps <- sort(ps, decreasing = T)
cols <- ifelse(ps > 75, "3+", ifelse(ps > 50, "2+", ifelse(ps > 25, "1+", "0")))
names(cols) <- names(ps)
df <- data.frame(Percentile = ps, Quartile = cols, Markers = names(ps), Category = markerCategories)
rownames(df) <- ps
ggplot(df, aes(x = Markers, y = Percentile, fill = Quartile)) + geom_bar(stat = "identity") + theme_minimal() + 
  scale_x_discrete(limits = df$Markers) + scale_fill_manual(values=c('gray','lightblue','pink','red')) +
  theme(axis.text.x = element_text(angle=90, vjust=0.5, hjust=1))

mat <- df[df$Category == "Signal Transduction",]

ggplot(mat, aes(x = Markers, y = Percentile, fill = Quartile)) + geom_bar(stat = "identity") + theme_minimal() + 
  scale_x_discrete(limits = mat$Markers) + scale_fill_manual(values=c('gray','lightblue','pink','red')) +
  theme(axis.text.x = element_text(angle=90, vjust=0.5, hjust=1))

plots <- lapply(unique(markerCategories), function(i){
  mat <- df[df$Category == i,]
  ggplot(mat, aes(x = Markers, y = Percentile, fill = Quartile)) + geom_bar(stat = "identity") + coord_flip() + theme_minimal() + 
          scale_x_discrete(limits = mat$Markers) + scale_fill_manual(values=c('gray','lightblue','pink','red')) +
          theme(axis.text.x = element_text(angle=90, vjust=0.5, hjust=1), 
                legend.position = "none", axis.title.y=element_blank())
})
p1 <- ggplot(df, aes(x = Markers, y = Percentile, fill = Quartile)) + geom_bar(stat = "identity") + 
  scale_fill_manual(values=c('gray','lightblue','pink','red')) 

ggarrange(plotlist = plots, align = "v", legend.grob = get_legend(p1), common.legend = T)

