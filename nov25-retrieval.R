library(tidyverse)
library(effsize)

ellipse <- read_csv("https://raw.githubusercontent.com/scrosseye/ELLIPSE-Corpus/main/ELLIPSE_Final_github_train.csv")

ellipse_g <- ellipse |> 
  filter(grade %in% c(8, 11, 12)) |> 
  mutate(
    stage = if_else(grade == 8, "middle", "high")
  ) |> 
  mutate(stage = factor(stage))

ellipse_g_summ <- ellipse_g |> 
  group_by(stage) |> 
  summarize(
    mean_MTLD = mean(MTLD, na.rm = TRUE),
    n_essays = n()
  )
#R will use the "high" stage as a reference, and...
#... the intercept and slope of lm(MTLD ~ stage)...
#... will be ~46 and ~-3 respectively

ellipse_g_mdl <- lm(MTLD ~ stage, ellipse_g)
summary(ellipse_g_mdl)
cohen.d(MTLD ~ stage, ellipse_g)
#5 
d <- d |> 
  mutate(stage_dummy = if_else(stage == "middle", 1, 0))

m2 <- lm(MTLD ~ stage_dummy, data = d)
summary(m2)

#6
d <- d %>% mutate(stage_releveled = relevel(stage, ref = "middle"))

m3 <- lm(MTLD ~ stage_releveled, data = d)
summary(m3)

#the intercept is now ~45 and the slope is ~3. The...
#... absolute value of the slope didn't change, and...
#... neither did the actual values of MTLD and stage

#7
ellipse_gr_mdl <- lm(MTLD ~ grade, ellipse_g)
summary(ellipse_gr_mdl)
ellipse_gr_mdl_fct <- lm(MTLD ~ factor(grade), ellipse_g)
summary(ellipse_gr_mdl_fct)

#8
ellipse_sum_mdl <- lm(MTLD ~ stage, data = ellipse_g,
                      contrasts = list(stage = contr.sum))
summary(ellipse_sum_mdl)






