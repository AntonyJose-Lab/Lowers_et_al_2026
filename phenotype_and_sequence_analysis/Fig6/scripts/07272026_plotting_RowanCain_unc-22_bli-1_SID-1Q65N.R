#data from Rowan Cain July 2026 

# Load Packages ####
pacman::p_load(pacman, tidyverse, readr)

### Set plot themes HRA paper
my_theme <- theme(panel.background = element_blank(),
                  panel.grid = element_blank(),
                  axis.line = element_line(linetype = 1, size = 0.5, lineend="round"),
                  axis.title = element_text(family = "Helvetica", face = "plain", colour = "black", size = 8),
                  axis.ticks = element_line(size = 0.5), axis.ticks.length = unit(.2, "cm"),
                  axis.text = element_text(family = "Helvetica", face = "plain", colour = "black", size = 8))

#plotting bli-1 first

#Create data frame
RNAi_feed = read_csv("phenotype_and_sequence_analysis/Fig6/data_CSVs/Sid-1_Q65N_bli-1_feed_data_07-14-2026.csv")

library(forcats)
RNAi_feed$Worm_strain_RNAi_type = fct_relevel(RNAi_feed$Worm_strain_RNAi_type,
                               "AMJ2164_bli-1",
                               "AMJ2166_bli-1",
                               "AMJ1438_bli-1")

#AMJ1438 background: AMJ2164 and AMJ2166 

mycolors = c( "azure4", "darkslategrey", "black")


ggplot(RNAi_feed, aes(x=RNAi_feed$Worm_strain_RNAi_type, y=RNAi_feed$Pct_blister)) + 
  geom_bar(stat= "identity") + 
  my_theme +
  geom_errorbar(aes(ymin=RNAi_feed$Lower_limit, ymax=RNAi_feed$Upper_limit), width=.2) +
  coord_flip() +
  scale_y_continuous(limits = c(-0.02, 1.1), breaks = c(0, 0.5, 1), expand = c(0, 0)) +
  theme(legend.position = "none") 

