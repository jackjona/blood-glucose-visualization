library(tidyverse)
library(lubridate)

# the big data frama
df <- tribble(
  ~Name,       ~BloodSugar, ~DateTime,
  "Ariana",    5.5,         "2026-07-22 08:54",
  "Ariana",    4.5,         "2026-07-22 11:32",
  "Ariana",    5.6,         "2026-07-22 12:35",
  "Ariana",    4.9,         "2026-07-22 15:17",
  "Ariana",    6.4,         "2026-07-23 08:35",
  "Ariana",    6.3,         "2026-07-23 13:02", #new
)

# just temp rn will move to main data frame later
extra_data <- tribble(
  ~Name,       ~BloodSugar, ~DateTime,
  "Ariana",    5.1,         "2026-07-23 18:00", #example
)


df_all <- bind_rows(df, extra_data)

df_all <- df_all %>%
  mutate(DateTime = ymd_hm(DateTime))


ggplot(df_all, aes(x = DateTime, y = BloodSugar, color = Name)) +
  geom_line(linewidth = 0.5) +
  geom_point(size = 3) +
  
    geom_text(
    aes(label = round(BloodSugar, 1)),
    vjust = -2,
    size = 4,
    show.legend = FALSE
  ) +
  
  scale_x_datetime(
    date_breaks = "3 hours",
    date_labels = "%b %d\n%H:%M",
    expand = expansion(mult = c(0.05, 0.1))
  ) +
  
  scale_y_continuous(
    breaks = seq(4, 8.5, by = 0.5),
    limits = c(4, 8.5)
  ) +
  
  
  labs(
    title = "Blood Sugar Over Time",
    x = "Date & Time",
    y = "Blood Sugar (mmol/L)"
  ) +
  theme_minimal(base_size = 14) +
  theme(
    plot.title = element_text(size = 18, face = "bold"),
    legend.title = element_blank(),
    panel.grid.minor = element_blank()
  )

