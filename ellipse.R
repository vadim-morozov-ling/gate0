library(tidyverse)
ellipse <- read_csv("https://raw.githubusercontent.com/scrosseye/ELLIPSE-Corpus/main/ELLIPSE_Final_github_train.csv")
glimpse(ellipse)
ggplot(
  ellipse,
  aes(x = Vocabulary, y = MTLD)
) +
  geom_point() +
  geom_smooth()