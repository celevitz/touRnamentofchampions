# Carly Levitz
# 12/5/2026
# Analyze all star christmas data

rm(list=ls())


directory <- "/Users/carlylevitz/Documents/Data/TOC/"
resultsraw <- read.csv(paste0(directory,"/results.csv"),header=T)
chefs <- read.csv(paste0(directory,"/chefs.csv"),header=T)

## aggregate totals for each christmas team
christmasresults <- resultsraw %>%
  filter(!(is.na(Christmas))) %>%
  group_by(season,episode,round,challenge,Christmas_team) %>%
  ## for christmas total, min, max, difference: I'll need to de-duplicate
  ##    rows based on grouping variables when I do the analysis
  mutate(christmastotal=sum(total,na.rm=T)
         ,min=min(total,na.rm=T)
         ,max=max(total,na.rm=T)
         ,difference = max-min
         ## want to be able to say whether sweet or savory was the better score
         ,higherscore=ifelse(total==max,1,0)) %>%
  ## difference between the teams in a single challenge
  ## in analysis, will need to de-duplicate rows based on the grouping variables
  ungroup() %>% group_by(season,episode,round,challenge) %>%
  mutate(challengemin=min(christmastotal,na.rm=T)
         ,challengemax = max(christmastotal,na.rm=T)
         ,challengedifference = challengemax-challengemin  )


## Gender distribution of sweet/savory: chi sq
allstargender <- christmasresults %>%
  select(season,chef,Christmas) %>%
  distinct() %>%
  left_join(chefs %>%
              select(chef,gender))

  chisq.test(allstargender$Christmas,allstargender$gender)
  # not statistically significant
