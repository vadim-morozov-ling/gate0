#1

library(tidyverse)
spr <- read_csv("data/fake_spr.csv")
glimpse(spr)

#2

count(spr, participant)
count(spr, passage)

#3

spr |> 
  group_by(participant) |> 
  summarize(
    avg_reading_time = mean(rt_ms, na.rm = TRUE, n = n())
  ) |> 
  arrange(desc(avg_reading_time))

#4

spr |> 
  filter(!is.na(rt_ms)) |> 
  group_by(passage, position, word) |> 
  summarize(
    mean_rt = mean(rt_ms), n = n()
  ) |> 
  arrange(desc(mean_rt))

#5

spr_trimmed <- spr |>
  filter(rt_ms >= 100, rt_ms <= 2000)

#6

spr_trimmed |>
  filter(is_target) |>
  group_by(band) |>
  summarise(mean_rt = mean(rt_ms), n = n())

#7

spr |>
  distinct(participant, passage, correct) |>
  group_by(participant) |>
  summarise(accuracy = mean(correct), n = n()) |>
  arrange(accuracy)












