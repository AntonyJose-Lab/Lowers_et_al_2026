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
RNAi_feed = read_csv("phenotype_and_sequence_analysis/FigS1/data_CSVs/08192026_bli-1_feed_repeat_paralog_strains_with_previous_minor_increases.csv")


library(forcats)
RNAi_feed$strain_RNAi = fct_relevel(RNAi_feed$strain_RNAi,
                                    "AMJ1324_bli",
                                        "AMJ1777_bli",
                                        "AMJ1776_bli",
                                        "AMJ1775_bli",
                                        "AMJ1774_bli",
                                        "AMJ1773_bli",
                                         "AMJ1772_bli",
                                         "AMJ1686_bli",
                                         "AMJ1685_bli",
                                         "AMJ1684_bli",
                                         "N2_bli")

ggplot(RNAi_feed, aes(x=RNAi_feed$strain_RNAi, y=RNAi_feed$percent_bli)) + 
  geom_bar(stat= "identity") + 
  my_theme +
  ylab ("Fraction silenced") + 
  geom_errorbar(aes(ymin=RNAi_feed$lower_limit, ymax=RNAi_feed$`upper limit`), width=.2) +
  coord_flip() +
  scale_y_continuous(limits = c(-0.1, 1.1), breaks = c(0, 0.5, 1), expand = c(0, 0)) 