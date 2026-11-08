library(tidyverse)

# 2026-11-04
v1 <- c(242, 13, 754, 334, 165, 732, 627, 440)
mean(v1, na.rm = TRUE)
median(v1)
sd(v1)
IQR(v1)

ellipse <- read_csv("https://raw.githubusercontent.com/scrosseye/ELLIPSE-Corpus/main/ELLIPSE_Final_github_train.csv")
ellipse |> 
  mutate(band = case_when(
    Vocabulary <= 2.5 ~ "Low",
    Vocabulary >= 4.0 ~ "High",
    Vocabulary > 2.5 & Vocabulary < 4.0 ~ "Mid"
  )) |> 
  group_by(band) |> 
  summarize(
    mean = mean(num_words3, na.rm = TRUE),
    median = median(num_words3, na.rm = TRUE),
    sd = sd(num_words3, na.rm = TRUE),
    IQR = IQR(num_words3, na.rm = TRUE),
    n = n()
  )
