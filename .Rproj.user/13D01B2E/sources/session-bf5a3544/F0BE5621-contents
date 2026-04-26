library(tidyverse)
library(broom)

# Model1: Baseline model
model1 <- lm(charges ~ age + bmi + children, data = df_clean)

summary(model1)

# Model2: 
model2 <- lm(charges ~ age + bmi + children + smoker + sex + region, data = df_clean)

summary(model2)

# Model3: with  featured nya variables
model3 <- lm(charges ~ age_group + bmi_category + risk_score +
               smoker + exercise_level + plan_type,
             data = df_clean)

summary(model3)

# Modelljämförelse

summary(model1)$r.squared
summary(model2)$r.squared
summary(model3)$r.squared

AIC(model1, model2, model3)



# Skapa en lista med tre modeller
model_list <- list(
  "Model 1: Baseline Model" = model1,
  "Model 2: Med viktiga kategoriska variabler " = model2,
  "MOdel 3: Med Featured Variables" = model3
)

# Använd map_df för att köra glance() på varje modell och slå ihop till en tibble
model_comparison <- map_df(model_list, glance, .id = "model_name") %>%
  select(model_name, r.squared, adj.r.squared, AIC, BIC, p.value) %>%
  arrange(AIC) 

# Visa resultatet
model_comparison
















