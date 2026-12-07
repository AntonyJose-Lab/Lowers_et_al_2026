#plotting C. elegans RNA-seq browser sid-1 paralog data
# Load Packages ####
pacman::p_load(pacman, tidyverse, readr, ggsignif, viridis, dplyr)


##theme used to make format consistent across figures (removes default gray ggplot2 background, dictates font size, axis ticks, etc.)
my_theme <- theme(panel.background = element_blank(),
                  panel.grid = element_blank(),
                  axis.line = element_line(linetype = 1, size = 0.5, lineend="round"),
                  axis.title = element_text(family = "Helvetica", face = "plain", colour = "black", size = 8),
                  axis.ticks = element_line(size = 0.5), axis.ticks.length = unit(.2, "cm"),
                  axis.text = element_text(family = "Helvetica", face = "plain", colour = "black", size = 8))

#Create data frame
log2cpm = read_csv("phenotype_and_sequence_analysis/Fig3/data_CSVs/08102026_caenorhabiditis_RNA-seq_browser_SID-1_paralogs_only.csv")

log2cpm %>% 
  mutate(gene = factor(gene,
                            levels = unique(gene)),
         stage = factor(stage,
                                  levels = unique(stage)))

log2cpm$gene = fct_relevel(log2cpm$gene,
                                "sid-1",
                                "chup-1",
                                "C08A9.3",
                                "C30E1.4")

log2cpm$stage = fct_relevel(log2cpm$stage,
                           "EE_028",
                           "EE_118",
                           "EE_199",
                           "EE_285",
                           "EE_378",
                           "EE_467",
                           "EE_574",
                           "EE_674",
                           "L1",
                           "L2",
                           "L3",
                           "L4",
                           "L4_male",
                           "YA",
                           "Dauer_Entry",
                           "Dauer",
                           "Dauer_Exit")


# Grouped
ggplot(log2cpm, aes(x = stage, y = log2cpm_value)) +
  geom_boxplot(outlier.shape = NA, color = "black") +
  geom_jitter() +
  facet_wrap(~ gene, nrow = 4) + 
  my_theme +
  theme(axis.text.x=element_text(angle = -90, hjust = 0))


