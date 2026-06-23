library(tidyverse)
library(ggplot2)
library(dplyr)
library(corrplot)
library(plotly)
library(skimr)
library(viridis)
library(readxl)

icu <- read.csv("ICU_dataset_cleaned.csv")

head(icu)
str(icu)
summary(icu)

colSums(is.na(icu))

skim(icu)

icu %>%
  summarise(
    avg_age = mean(Age, na.rm = TRUE),
    avg_resp = mean(RespRate_median, na.rm = TRUE),
    avg_temp = mean(Temp_median, na.rm = TRUE)
  )

ggplot(icu, aes(x = Age)) +
  geom_histogram(fill = "steelblue", bins = 30) +
  theme_minimal() +
  labs(title = "Age Distribution of ICU Patients")

ggplot(icu, aes(x = factor(In.hospital_death))) +
  geom_bar(fill = "tomato") +
  theme_minimal() +
  labs(
    title = "In-Hospital Mortality Distribution",
    x = "Death (0 = Survived, 1 = Died)"
  )
