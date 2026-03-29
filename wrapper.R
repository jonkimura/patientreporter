#' Create PDF reports based on the patient data and the static PDF content
#' 
#' First the dynamic part of the report is generated using the PDFGenerator.Rmd 
#' using the patient data.
#' Then, the static PDF content is appended to the end to generate a 
#' combined PDF
pdata <- data.table::fread(here::here("Data", "Patient_Data_Output.csv"), 
                           header = T, 
                           data.table = F)
for (i in 1:nrow(pdata)) {
  outfile <- paste0("Report-", pdata[i, "Theralink Id"], ".pdf")
  rmarkdown::render("PDFGenerator.Rmd", params = list(
    patientNumber = i
  ),
  output_file = "temp.pdf"
  )
  pdftools::pdf_combine(c("temp.pdf", 
                          here::here("Data", 
                                     "Theralink Analyte Descriptions.pdf")), 
              output = outfile)
}
