library(kableExtra)
library(knitr)
library(data.table)
library(ggplot2)
library(ggpubr)

colors <- data.table::fread("Data/Colors.csv", header = F, data.table = F)
cols <- colors[,2]
names(cols) <- colors[,1]
pdata <- data.table::fread("Data/Patient_Data_Output.csv", header = T, data.table = F)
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

categories <- data.table::fread("Data/Categories.csv", header = T, data.table = F)
markerCategories <- categories$Category
names(markerCategories) <- categories$Marker