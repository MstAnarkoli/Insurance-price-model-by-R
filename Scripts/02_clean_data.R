# install.packages("skimr")
# install.packages("gtsummary")

library(gtsummary)
library(tidyverse)
library(dplyr)
library(stringr)
library(skimr)


str(df)
summary(df)
colSums(is.na(df))


df$annual_checkups[is.na(df$annual_checkups)] <- 
  median(df$annual_checkups, na.rm = TRUE)

df$bmi[is.na(df$bmi)] <- 
  mean(df$bmi, na.rm = TRUE)


unique(df$sex)
unique(df$region)
unique(df$smoker)
unique(df$chronic_condition)
unique(df$exercise_level)
unique(df$plan_type)
unique(df$prior_accidents)
unique(df$prior_claims)
unique(df$annual_checkups)


df$exercise_level[df$exercise_level == ""] <- NA



df_clean <- df %>% 
  mutate(
    region = str_trim(region),
    region = str_to_title(region),
    plan_type = str_trim(plan_type),
    plan_type = str_to_lower(plan_type),
    smoker = str_trim(smoker),
    smoker = str_to_title(smoker),
    sex = str_to_title(sex),
  )

unique(df_clean$region)
unique(df_clean$sex)
unique(df_clean$smoker)
unique(df_clean$plan_type)
unique(df_clean$exercise_level)


df_clean <- df_clean %>% 
  mutate(
    sex = as.factor(sex),
    region = as.factor(region),
    smoker = as.factor(smoker),
    chronic_condition = as.factor(chronic_condition),
    exercise_level = as.factor(exercise_level),
    plan_type = as.factor(plan_type)
  )

# skapa nya variabler
df_clean$age_group <- cut(df_clean$age,
                      breaks = c(0, 30, 45, 60, 100),
                      labels = c("young", "adult", "middle_age", "senior"))

df_clean$bmi_category <- cut(df_clean$bmi,
                         breaks = c(0, 18.5, 25, 30, 100),
                         labels = c("underweight", "normal", "overweight", "obese"))

df_clean$risk_score <- df_clean$prior_accidents +
  df_clean$prior_claims +
  as.numeric(df_clean$chronic_condition == "yes")


unique(df_clean$risk_score)

glimpse(df_clean)

skim(df_clean)














