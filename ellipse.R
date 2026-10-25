library(tidyverse)
ellipse <- read_csv("https://raw.githubusercontent.com/scrosseye/ELLIPSE-Corpus/main/ELLIPSE_Final_github_train.csv")
glimpse(ellipse)
ggplot(
  ellipse,
  aes(x = Vocabulary, y = MTLD)
) +
  geom_point() +
  geom_smooth(method = "lm")

# ch1 drills --------------------------------------------------------------

ggplot(
  ellipse,
  aes(x = MTLD) 
) +
  geom_histogram(binwidth = 2)

# essays per grade

ggplot(
  ellipse,
  aes(x = grade)
) +
  geom_bar() +
  labs(x = "Grade", y = "Essays")

#MTLD faceting

ggplot(
  ellipse,
  aes(x = Vocabulary, y = MTLD)
) +
  geom_point() +
  geom_smooth(method = "lm") +
  facet_wrap(~grade)

ggsave(filename = "MTLD-faceting.png", width = 8, height = 5)

# ch3 drills --------------------------------------------------------------

#exercise 1

#high band
ellipse |> 
  filter(Vocabulary >= 4)

#low band
ellipse |> 
  filter(Vocabulary <= 2.5)

# exersise 2

ellipse |> 
  filter(prompt == "Distance learning")

ellipse |>
  filter(prompt == "Distance learning", Vocabulary >= 4)

# exercise 3

ellipse |> 
  distinct(prompt)

# exercise 4

ellipse |> 
  arrange(desc(MTLD)) |> 
  relocate(MLTD)

# exercise 5

ellipse |> 
  mutate(
    words_per_sentence = num_words3 / num_sent, #num_words3 = whitespace count; num_words is inflated by padding in some essays
    .before = 1
  ) |> 
  arrange(desc(words_per_sentence))

# exercise 6

ellipse |> 
  select(id = text_id_kaggle, prompt, MTLD, Cohesion:Conventions)

# More practice

ellipse <- ellipse |> 
  mutate(band = case_when(
    Vocabulary <= 2.5 ~ "Low",
    Vocabulary >= 4 ~ "High",
    .default = "Mid"
  )) |>
  count(band)

# checkpoint-1 ------------------------------------------------------------

library(tidyverse)
library(ggthemes)
ellipse <- read_csv("https://raw.githubusercontent.com/scrosseye/ELLIPSE-Corpus/main/ELLIPSE_Final_github_train.csv")
glimpse(ellipse)
ellipse |> 
  filter(prompt == "Individuality")

ggplot(
  ellipse,
  aes(x = Vocabulary, y = MTLD)
) + 
  geom_point() +
  geom_smooth(method = "lm", se = FALSE) +
  labs(title = "MTLD against Vocabulary score", caption = "There is a positive correlation between vocabulary score and MTLD", x = "Vocabulary score", y = "MTLD")

band_table <- ellipse |>
  mutate(
    band = case_when(
      Vocabulary <= 2.5 ~ "Low",
      Vocabulary >= 4 ~ "High",
      .default = "Mid"
    ),
    words_per_sentence = num_words3 / num_sent
  ) |>
  group_by(band) |>
  summarise(
    mean_MTLD = mean(MTLD),
    mean_wps = mean(words_per_sentence),
    median_wps = median(words_per_sentence),
    n = n()
  )







