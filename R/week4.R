# Script Settings and Resources
setwd(dirname(rstudioapi::getActiveDocumentContext()$path))
library(tidyverse)

# Data Import
import_tbl <- read_delim(file = "../data/week4.dat", col_names = c("casenum", "parnum", "stimver", "datadate", "qs"), delim = "-")
glimpse(import_tbl)
wide_tbl <- separate(import_tbl, qs, into = c("q1", "q2", "q3", "q4", "q5"), sep = " - ")
wide_tbl[,5:9] <- sapply(wide_tbl[,5:9], as.integer)
wide_tbl$datadate <- parse_date_time(wide_tbl$datadate, orders = "b d y HMS")
wide_tbl[,5:9] <- lapply(wide_tbl[,5:9], function(x) {x[x == 0] <- NA; x})
wide_tbl <- wide_tbl[!is.na(wide_tbl$q2), ]
long_tbl <- wide_tbl %>% pivot_longer(cols = q1:q5, names_to = "question", values_to = "response")