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