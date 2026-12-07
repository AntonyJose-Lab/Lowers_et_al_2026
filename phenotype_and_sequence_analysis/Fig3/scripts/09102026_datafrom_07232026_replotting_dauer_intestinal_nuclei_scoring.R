#replotting combined dauer anterior nuceli scoring (post 10, 15, and 20 days from passaging)
#removed single animal that could not be scored

# Load Packages ####
pacman::p_load(pacman, tidyverse, readr)

### Set plot themes HRA paper
my_theme <- theme(panel.background = element_blank(),
                  panel.grid = element_blank(),
                  axis.line = element_line(linetype = 1, size = 0.5, lineend="round"),
                  axis.title = element_text(family = "Helvetica", face = "plain", colour = "black", size = 8),
                  axis.ticks = element_line(size = 0.5), axis.ticks.length = unit(.2, "cm"),
                  axis.text = element_text(family = "Helvetica", face = "plain", colour = "black", size = 8))

#Create data frame
RNAi_feed = read_csv("phenotype_and_sequence_analysis/Fig3/data_CSVs/09102026_datafrom_07232026_replotting_anterior_intestinal_nuclei.csv")

library(forcats)
RNAi_feed$strain = fct_relevel(RNAi_feed$strain,
                               "AMJ976",
                               "AMJ978", 
                               "AMJ975")

ggplot(RNAi_feed, aes(x=RNAi_feed$strain, y=RNAi_feed$percent_off)) + 
  geom_bar(stat= "identity") + 
  my_theme +
  geom_errorbar(aes(ymin=RNAi_feed$lower_limit, ymax=RNAi_feed$upper_limit), width=.2) +
  coord_flip() +
  scale_y_continuous(limits = c(-0.1, 1.1), breaks = c(0, 0.5, 1), expand = c(0, 0)) +
  theme(legend.position = "none") 