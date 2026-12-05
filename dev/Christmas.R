# Carly Levitz
# 12/5/2026
# Analyze all star christmas data

rm(list=ls())


directory <- "/Users/carlylevitz/Documents/Data/TOC/"
resultsraw <- read.csv(paste0(directory,"/results.csv"),header=T)
chefs <- read.csv(paste0(directory,"/chefs.csv"),header=T)


## Gender distribution of sweet/savory: chi sq
allstargender <- resultsraw %>%
  select(season,chef,Christmas) %>%
  filter(!(is.na(Christmas))) %>%
  distinct() %>%
  left_join(chefs %>%
              select(chef,gender))

  chisq.test(allstargender$Christmas,allstargender$gender)
  # not statistically significant
