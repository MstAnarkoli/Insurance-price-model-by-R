
library(tidyverse)
library(ggplot2)
library(dplyr)
library(scales)
library(viridis)
library(ggrepel)

# Summary
summary(df_clean)
summary(select(df_clean, where(is.numeric)))
table(df_clean$smoker)
table(df_clean$sex)
table(df_clean$region)

# Grouped summary-smoker vs charges
df_clean %>%
  group_by(smoker) %>%
  summarise(mean_charges = mean(charges))
# Tolkning: Rökare har högre genomsnittliga avgifter än icke-rökare.

# Grouped summary-age vs charges
df_clean %>%
  group_by(age_group) %>%
  summarise(mean_charges = mean(charges))
# Tolkning: Genomsnittliga avgifterna ökar med högre åldersgrupp.



# Fördelning av försäkringsavgifter
p1 <- ggplot(df_clean, aes(x = charges, fill = after_stat(x))) + 
  geom_histogram(bins = 30, color = "white", linewidth = 0.3) +
  scale_fill_viridis_c(option = "plasma") + # 'c' for continuous scale
  labs(
    title = "Fördelning av försäkringsavgifter",
    
    x = "Charges ($)",
    y = "Frequency",
    fill = "Charge Level"
  ) +
  theme_minimal()
print(p1)

# Tolkning:
# Fördelningen är högersned, vilket indikerar att de flesta kunder har 
# måttliga kostnader, medan en mindre grupp har mycket höga avgifter.


# Age vs Charge med de 5 mest kostnadsintensiva kunderna framhävda
top_points <- df_clean %>%
  arrange(desc(charges)) %>%
  slice(1:5)

p2 <-ggplot(df_clean, aes(x = age, y = charges, color = charges)) +
  
  geom_point(alpha = 0.6) +
  geom_point(
    data = top_points,
    color = "red",
    size = 3
  ) +
  geom_text_repel(
    data = top_points,
    aes(label = customer_id),
    color = "red",
    size = 4
  ) +
  geom_smooth(method = "lm", color = "black") +
  scale_color_viridis(option = "plasma") +
  labs(
    title = "Age vs Charges med de 5 mest kostnadsintensiva kunderna",
    x = "Age",
    y = "Charges",
    color = "Charges"
  )

print(p2)
#Tolkning:
# Det finns ett positivt samband mellan ålder och avgifter.
# Några få högkostnadskunder sticker ut, vilket indikerar extrema fall.


# Age group vs Charge
p3 <-ggplot(df_clean, aes(x = age_group, y = charges, fill = age_group)) +
  geom_boxplot() +
  scale_fill_viridis(option = "plasma", discrete = TRUE) +
  labs(
    title = "Age Group vs Charges",
    x = "Age Group",
    y = "Charges"
  ) +
  theme_minimal()
print(p3)
# Tolkning:
# Avgifter tenderar att öka med åldersgruppen,
# vilket indikerar att äldre individer har högre försäkringskostnader.


# Smoking status vs Charges 
p4 <-ggplot(df_clean, aes(x = smoker, y = charges, fill = smoker)) +
  geom_boxplot() +
  scale_fill_viridis(option = "plasma", discrete = TRUE) +
  labs(
    title = "Smoking Status vs Charges",
    x = "Smoker",
    y = "Charges"
  ) +
  theme_minimal()
print(p4)
# Tolkning:
# Rökare har betydligt högre avgifter jämfört med icke-rökare,
# vilket tyder på att rökning är en viktig kostnadsdrivare.

# BMI vs Charges
p5 <-ggplot(df_clean, aes(x = bmi, y = charges, color = charges)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "lm", color = "black") +
  scale_color_viridis(option = "plasma") +
  labs(
    title = "BMI vs Charges",
    x = "BMI",
    y = "Charges",
    color = "Charges"
  ) +
  theme_minimal()
print(p5)
# Tolkning:
# Högre BMI verkar vara förknippat med högre försäkringsavgifter,
# vilket indikerar på ökad hälsorisk med högt bmi värde.


# BMI category vs Charges
p6 <-ggplot(df_clean, aes(x = bmi_category, y = charges, fill = bmi_category)) +
  geom_boxplot() +
  scale_fill_viridis(option = "plasma", discrete = TRUE) +
  labs(
    title = "BMI kategorivis  försäkringskostnader Box plot",
    x = "BMI Category",
    y = "Charges"
  ) +
  theme_minimal()
print(p6)

# Tolkning: Högre BMI-grupper verkar vara förknippade med 
# högre försäkringspremier, vilket indikerar ökad hälsorisk 
# med ett högre BMI-grupper.



# Chronic Condition vs Charges
p7 <-ggplot(df_clean, aes(x = chronic_condition, y = charges, fill = chronic_condition)) +
  geom_boxplot() +
  scale_fill_viridis(option = "plasma", discrete = TRUE) +
  labs(
    title = "Chronic Condition vs Charges",
    x = "Chronic Condition",
    y = "Charges"
  ) +
  theme_minimal()
print(p7)
# Tolkning:
# Kunder med kroniska sjukdomar tenderar att ha högre avgifter.


# Risk score vs charge
p8 <-ggplot(df_clean, aes(x = risk_score, y = charges, color = risk_score)) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "lm", color = "black") +
  scale_color_viridis(option = "plasma") +
  labs(
    title = "Risk Score vs Charges",
    x = "Risk Score",
    y = "Charges"
  ) +
  theme_minimal()
print(p8)

# Tolkning:
# Högre riskpoäng är förknippade med högre avgifter,
# vilket indikerar att ackumulerade riskfaktorer ökar försäkringskostnaderna.



# Spara alla diagram i figurmappen
save_plot <- function(plot, filename) {
  ggsave(
    filename = paste0("Figures/", filename),
    plot = plot,
    width = 10,
    height = 6,
    dpi = 300
  )
}

# save_plot(p1, "P1_Fördelning av försäkringsavgifter.png")
# save_plot(p2, "P2_Age vs Charges.png")
# save_plot(p3, "P3_Age Group vs Charges.png")
# save_plot(p4, "P4_Smoking Status vs Charges.png")
# save_plot(p5, "P5_BMI vs Charges.png")
# save_plot(p6, "P6_BMI kategorivis  försäkringskostnader Box plot.png")
# save_plot(p7, "P7_Chronic Condition vs Charges.png")
# save_plot(p8, "P8_Risk score vs charge.png")

