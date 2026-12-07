# Load Packages ####
pacman::p_load(pacman, tidyverse, readr)

### Set plot themes HRA paper
my_theme <- theme(panel.background = element_blank(),
                  panel.grid = element_blank(),
                  axis.line = element_line(linetype = 1, size = 0.5, lineend="round"),
                  axis.title = element_text(family = "Helvetica", face = "plain", colour = "black", size = 10),
                  axis.ticks = element_line(size = 0.5), axis.ticks.length = unit(.2, "cm"),
                  axis.text = element_text(family = "Helvetica", face = "plain", colour = "black", size = 10))

#Create data frame
RNAi_feed = read_csv("phenotype_and_sequence_analysis/FigS7/data_CSVs/06222026_combined_past_bli-1_AMJ1438_RNAi_feeds.csv")



library(forcats)
RNAi_feed$strain_RNAi = fct_relevel(RNAi_feed$strain_RNAi,
                                    "12102024feed_AMJ1438_bli-1",
                                    "12102024feed_N2_bli-1", 
                                    "03152026feed_AMJ1438_bli-1", 
                                    "03152026feed_N2_bli-1",
                                    "10282024feed_AMJ1438_bli-1", 
                                    "10282024feed_N2_bli-1")
                               

mycolors = c("black","orange", "black","orange", "black", "orange")



ggplot(RNAi_feed, aes(x=RNAi_feed$strain_RNAi, y=RNAi_feed$percent_bli,
                      fill=RNAi_feed$strain_RNAi)) + 
  geom_bar(stat= "identity") + 
  my_theme +
  geom_errorbar(aes(ymin=RNAi_feed$lower_limit, ymax=RNAi_feed$upper_limit), width=.2) +
  coord_flip() +
  scale_fill_manual (values = mycolors) +
  scale_y_continuous(limits = c(-0.1, 1.1), breaks = c(0, 0.5, 1), expand = c(0, 0)) +
  theme(legend.position = "none") 


