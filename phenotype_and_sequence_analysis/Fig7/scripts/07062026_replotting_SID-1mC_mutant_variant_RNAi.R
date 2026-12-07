#replotting both 07012026 and 06212026 SID-1::mCherry variant RNAi feeds for 
#positioning next to replotted quantification 

#unc-22 feed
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
RNAi_feed = read_csv("phenotype_and_sequence_analysis/Fig7/data_CSVs/07012026_unc-22_SID-1mC_variant_feed.csv")

library(forcats)
RNAi_feed$strain = fct_relevel(RNAi_feed$strain,
                               "wild type",
                               "SID-1[A399]::mCherry",
                               "SID-1(R172W/A173T)[A399]::mCherry", 
                               "SID-1(S536I)::[A399]mCherry")

mycolors = c("orange", "black",
             "azure4",
             "azure4", 
             "azure4")



ggplot(RNAi_feed, aes(x=RNAi_feed$strain, y=RNAi_feed$fraction_twitch,
                      fill=RNAi_feed$strain)) + 
  geom_bar(stat= "identity") + 
  my_theme +
  geom_errorbar(aes(ymin=RNAi_feed$lower_limit, ymax=RNAi_feed$upper_limit), width=.2) +
  coord_flip() +
  scale_fill_manual (values = mycolors) +
  scale_y_continuous(limits = c(-0.1, 1.1), breaks = c(0, 0.5, 1), expand = c(0, 0)) +
  theme(legend.position = "none") 

#exported dimensions 400x150 

#to replot bli-1 feed

#Create data frame
RNAi_feed = read_csv("phenotype_and_sequence_analysis/Fig7/data_CSVs/06212026_SID-1mCherry_bli-1_feed_tags_only.csv")

RNAi_feed$strain = fct_relevel(RNAi_feed$strain,
                               "wild type",
                               "SID-1[A399]::mCherry",
                               "SID-1(R172W/A173T)[A399]::mCherry", 
                               "SID-1(S536I)::[A399]mCherry")


ggplot(RNAi_feed, aes(x=RNAi_feed$strain, y=RNAi_feed$percent_bli,
                      fill=RNAi_feed$strain)) + 
  geom_bar(stat= "identity") + 
  my_theme +
  geom_errorbar(aes(ymin=RNAi_feed$lower_limit, ymax=RNAi_feed$upper_limit), width=.2) +
  coord_flip() +
  scale_fill_manual (values = mycolors) +
  scale_y_continuous(limits = c(-0.1, 1.1), breaks = c(0, 0.5, 1), expand = c(0, 0)) +
  theme(legend.position = "none") 



#export all plots at 400x150 dimensions

