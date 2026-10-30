library(tidyverse)
library(palmerpenguins)
ellipse <- read_csv("https://raw.githubusercontent.com/scrosseye/ELLIPSE-Corpus/main/ELLIPSE_Final_github_train.csv")

penguins |> 
  group_by(species) |> 
  summarise(
    mean_bm = mean(body_mass_g, na.rm = TRUE),
    n = n()
  )

ellipse |> 
  mutate(band = case_when(
    Vocabulary >= 4.0 ~ "High",
    Vocabulary <= 2.5 ~ "Low",
    .default = "Mid"
  )) |> 
  group_by(band) |> 
  summarise(
    mean_MTLD = mean(MTLD),
    mean_wps = mean(num_words3 / num_sent),
    median_wps = median(num_words3 / num_sent),
    n = n()
  )
  