#07282026 plotting SID-1[Q65N] data against newly collected AMJ1438 control images 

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
quantmC = read_csv("phenotype_and_sequence_analysis/Fig6/data_CSVs/07282026_Q65NvsnewlyimagedAMJ1438.csv")


mycolors = c( "azure4", "darkslategrey", "black")

library(forcats)
quantmC$strain = fct_relevel(quantmC$strain,
                             "AMJ2164", 
                                "AMJ2166",
                                "AMJ1438")

#Use ggplot - using boxlplot here
ggplot(quantmC,
       aes(x = quantmC$strain, y = quantmC$IntDen, color=quantmC$strain)) +
  #scale_fill_manual (values = mycolors) +
  geom_boxplot(outlier.shape = NA, color = "black") +
  geom_jitter() +
  coord_flip() +
  xlab("strain") +
  ylab("a.u.") + 
  my_theme +
  scale_color_manual (values = mycolors) +
  theme(legend.position = "none") +
  scale_y_continuous(limits = c(0, 7e+06)) 






