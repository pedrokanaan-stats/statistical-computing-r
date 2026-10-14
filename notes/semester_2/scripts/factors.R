library(forcats)
library(tidyverse)
View(gss_cat)

gss_cat %>%
  filter(!is.na(tvhours)) %>%
  group_by(relig) %>%
  summarise(tvhours = mean(tvhours)) %>%
  ggplot(aes(tvhours, relig)) +
  geom_point()

#REORDERING LEVELS

gss_cat %>%
  filter(!is.na(tvhours)) %>%
  group_by(relig) %>%
  summarise(tvhours = mean(tvhours)) %>%
  ggplot(aes(tvhours, fct_reorder(relig, tvhours))) +
  geom_point()


gss_cat |> 
  filter(!is.na(tvhours)) |> 
  group_by(marital) |> 
  summarise(tvhours = mean(tvhours)) |> 
  ggplot(aes(tvhours, fct_reorder(marital, tvhours))) +
  geom_point()

gss_cat %>%
  ggplot(aes(fct_infreq(marital))) + geom_bar()

gss_cat %>%
  ggplot(aes(fct_rev(fct_infreq(marital)))) + geom_bar()


#CHANGING LEVELS


gss_cat |> 
  filter(!is.na(tvhours)) |> 
  group_by(partyid) |> 
  summarise(tvhours = mean(tvhours)) |> 
  ggplot(aes(tvhours, fct_reorder(partyid, tvhours))) +
  geom_point() +
  labs(y = "partyid")

gss_cat %>%
  filter(!is.na(tvhours)) %>%
  mutate(partyid = fct_recode(partyid,
                              "Republican, strong" = "Strong republican",
                              "Republican, weak" = "Not str republican",
                              "Independent, near rep" = "Ind,near rep",
                              "Independent, near dem" = "Ind,near dem",
                              "Democrat, weak" = "Not str democrat",
                              "Democrat, strong" = "Strong democrat")) %>% 
  group_by(partyid) %>%
  summarise(tvhours = mean(tvhours)) %>%
  ggplot(aes(tvhours, fct_reorder(partyid, tvhours))) +
  geom_point() + labs(y = "partyid")


#COLLAPSING LEVELS

gss_cat %>%
  filter(!is.na(tvhours)) %>%
  mutate(partyid = fct_collapse(partyid,
                                conservative = c("Strong republican", 
                                                 "Not str republican", 
                                                 "Ind,near rep"),
                                liberal = c("Strong democrat", 
                                            "Not str democrat", 
                                            "Ind,near dem")) |> 
           fct_lump()) %>% 
  group_by(partyid) %>%
  summarise(tvhours = mean(tvhours)) %>%
  ggplot(aes(tvhours, fct_reorder(partyid, tvhours))) +
  geom_point() + labs(y = "partyid")
