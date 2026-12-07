# Load Packages ####
pacman::p_load(pacman, tidyverse, readr, ggsignif, viridis, dplyr, ggpattern)


##theme used to make format consistent across figures (removes default gray ggplot2 background, dictates font size, axis ticks, etc.)
my_theme <- theme(panel.background = element_blank(),
                  panel.grid = element_blank(),
                  axis.line = element_line(linetype = 1, size = 0.5, lineend="round"),
                  axis.title = element_text(family = "Helvetica", face = "plain", colour = "black", size = 10),
                  axis.ticks = element_line(size = 0.5), axis.ticks.length = unit(.2, "cm"),
                  axis.text = element_text(family = "Helvetica", face = "plain", colour = "black", size = 10))

#Create data frame
df = read_csv("phenotype_and_sequence_analysis/FigS5/data_CSVs/07092026_percent_identities_for_bar_graph.csv")

df$region = fct_relevel(df$region,
                        "full",
                        "ECD_only",
                        "ICL_only",
                        "TMDs_without1-2loop")
df$comparison = fct_relevel(df$comparison,
                        "SID-1-CHUP-1",
                        "SID-1-C08A9.3",
                        "SID-1-C30E1.4",
                        "CHUP-1-C08A9.3",
                        "CHUP-1-C30E1.4",
                        "C08A9.3-C30E1.4")


df %>% 
  mutate(comparison = factor(comparison,
                            levels = unique(comparison)),
         region = factor(region,
                                  levels = unique(region)))

mycolors = c("black", "white", "grey", "lightgrey")

# Grouped
ggplot(df, aes(x = df$region, y = df$percent_identity, fill = df$region)) +
  scale_fill_manual (values = mycolors) +
  scale_pattern_manual(
    "Position",
    values = c("none", "stripe", "none", "crosshatch")
  ) +
  geom_col_pattern(
    aes(pattern = region),
    position = "dodge",
    pattern_angle = 45,
    pattern_density = 0.05,
    pattern_spacing = .04,
    pattern_fill = "black",
    color = "black"
  ) +
  facet_grid(~ comparison, switch = "x", scales = "free", space = "free") +
  my_theme +
  scale_y_continuous(limits = c(-0.5, 100), 
                     breaks = c(0, 25, 50, 75, 100), 
                     expand = c(0, 0)) 
  

