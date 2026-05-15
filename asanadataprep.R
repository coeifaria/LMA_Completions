library(tidyverse)
all_LMAs <- read.csv("all_LMAs.csv")
#completion_time

completion_time2 <- all_LMAs %>%
  filter(!is.na(College)) %>%
  #filter(!is.na(DateMarkedComplete)) %>%
  rename(done = `Section.Column`) %>%
  mutate(
    DateReceived = mdy(DateReceived),
    DateMarkedComplete = mdy(DateMarkedComplete),
      date_dist =  as.numeric(difftime(mdy(Sys.Date()), ifelse(!is.na(DateReceived),(DateReceived), 0))),
         monthyear = paste(as.character(year(DateReceived)), as.character(month(DateReceived)), sep = "-"))

write.csv(completion_time2, "Completion_time2.csv")



