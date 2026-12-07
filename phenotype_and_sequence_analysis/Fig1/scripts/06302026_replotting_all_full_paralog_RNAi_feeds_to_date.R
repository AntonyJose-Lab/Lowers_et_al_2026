#replotting data from all paralog feeds from Fig. 1 of the paralog paper 

#replot bli-1 and unc-22 as bar plots 
#replot pos-1 feed with key to defects 

# Load Packages ####
pacman::p_load(pacman, tidyverse, readr)

### Set plot themes HRA paper - changed text size to 8 point
my_theme <- theme(panel.background = element_blank(),
                  panel.grid = element_blank(),
                  axis.line = element_line(linetype = 1, size = 0.5, lineend="round"),
                  axis.title = element_text(family = "Helvetica", face = "plain", colour = "black", size = 8),
                  axis.ticks = element_line(size = 0.5), axis.ticks.length = unit(.2, "cm"),
                  axis.text = element_text(family = "Helvetica", face = "plain", colour = "black", size = 8))

#bli-1 paralog feed 
#performed the initial feed (05232024) and one replicate feed (06012024)
#the feed which had been presented in Fig. 1 to date has been the 05232026 feed

RNAi_feed = read_csv("phenotype_and_sequence_analysis/Fig1/data_CSVs/05232024_bli1_full_sid1_paralog_feed_CIs.csv")
library(forcats)
RNAi_feed$Strain = fct_relevel(RNAi_feed$Strain,
                               "C30E1.4(non)chup-1(non)C08A9.3(non)sid-1(del)",
                               "C30E1.4(non)C08A9.3(non)sid-1(del)",
                               "C30E1.4(non)sid-1(del)chup-1(non)",
                               "C08A9.3(non)chup-1(non)sid-1(del)",
                               "C08A9.3(non)sid-1(del)",
                               "C30E1.4(non)sid-1(del)",
                               "chup-1(non)sid-1(del)",
                               "sid-1(del)",
                               
                               "C30E1.4(non)chup-1(non)C08A9.3(non)",
                               "C30E1.4(non)C08A9.3(non)",
                               "C30E1.4(non)chup-1(non)",
                               "C08A9.3(non)chup-1(non)",
                               "C08A9.3(non)",
                               "C30E.14(non)",
                               "chup-1(non)",
                               "wildtype")

ggplot(RNAi_feed, aes(x=RNAi_feed$Strain, y=RNAi_feed$Percent_bli,
                      fill = "purple")) + 
  geom_bar(stat= "identity") + 
  my_theme +
  geom_errorbar(aes(ymin=RNAi_feed$Lower_limit, ymax=RNAi_feed$Upper_limit), width=.2) +
  coord_flip() +
  #scale_fill_manual (values = mycolors) +
  scale_y_continuous(limits = c(-0.1, 1.1), breaks = c(0, 0.5, 1), expand = c(0, 0)) +
  theme(legend.position = "none") 

#unc-22 feed from 06052024:

#Create data frame
unc_feed = read_csv("phenotype_and_sequence_analysis/Fig1/data_CSVs/08122025_datafrom06052024_unc-22fullparalogfeed.csv")
unc_feed$strain = fct_relevel(unc_feed$strain,
                              "C30E1.4(non)chup-1(non)C08A9.3(non)sid-1(del)",
                              "C30E1.4(non)C08A9.3(non)sid-1(del)",
                              "C30E1.4(non)sid-1(del)chup-1(non)",
                              "C08A9.3(non)chup-1(non)sid-1(del)",
                              "C08A9.3(non)sid-1(del)",
                              "C30E1.4(non)sid-1(del)",
                              "chup-1(non)sid-1(del)",
                              "sid-1(del)",
                              
                              "C30E1.4(non)chup-1(non)C08A9.3(non)",
                              "C30E1.4(non)C08A9.3(non)",
                              "C30E1.4(non)chup-1(non)",
                              "C08A9.3(non)chup-1(non)",
                              "C08A9.3(non)",
                              "C30E.14(non)",
                              "chup-1(non)",
                              "wildtype")

ggplot(unc_feed, aes(x=unc_feed$strain, y=unc_feed$percent_twitch,
                      fill = "purple")) + 
  geom_bar(stat= "identity") + 
  my_theme +
  geom_errorbar(aes(ymin=unc_feed$`Lower limit`, ymax=unc_feed$`Upper limit`), width=.2) +
  coord_flip() +
  #scale_fill_manual (values = mycolors) +
  scale_y_continuous(limits = c(-0.1, 1.1), breaks = c(0, 0.5, 1), expand = c(0, 0)) +
  theme(legend.position = "none") 


#pos-1 feed from 11102024 - previously replotted on 062025
#Create data frame
brood = read_csv("phenotype_and_sequence_analysis/Fig1/data_CSVs/11112024-11222024_sid-1_full_pos_feed_7days_defectscoring4days.csv")

library(forcats)
brood$Strain_RNAi = fct_relevel(brood$Strain_RNAi,
                                "C30E1.4(non)chup-1(non)C08A9.3(non)sid-1(del)pos-1",
                                "C30E1.4(non)chup-1(non)C08A9.3(non)sid-1(del)L4440",
                                "C30E1.4(non)C08A9.3(non)sid-1(del)pos-1",
                                "C30E1.4(non)C08A9.3(non)sid-1(del)L4440",
                                "C30E1.4(non)sid-1(del)chup-1(non)pos-1",
                                "C30E1.4(non)sid-1(del)chup-1(non)L4440",
                                "C08A9.3(non)chup-1(non)sid-1(del)pos-1",
                                "C08A9.3(non)chup-1(non)sid-1(del)L4440",
                                "C08A9.3(non)sid-1(del)pos-1",
                                "C08A9.3(non)sid-1(del)L4440",
                                "C30E1.4(non)sid-1(del)pos-1",
                                "C30E1.4(non)sid-1(del)L4440",
                                "chup-1(non)sid-1(del)pos-1",
                                "chup-1(non)sid-1(del)L4440",
                                "sid-1(del)pos-1",
                                "sid-1(del)L4440",
                                
                                "C30E1.4(non)chup-1(non)C08A9.3(non)pos-1",
                                "C30E1.4(non)chup-1(non)C08A9.3(non)L4440",
                                "C30E1.4(non)C08A9.3(non)pos-1",
                                "C30E1.4(non)C08A9.3(non)L4440",
                                "C30E1.4(non)chup-1(non)pos-1",
                                "C30E1.4(non)chup-1(non)L4440",
                                "C08A9.3(non)chup-1(non)pos-1",
                                "C08A9.3(non)chup-1(non)L4440",
                                "C08A9.3(non)pos-1",
                                "C08A9.3(non)L4440",
                                "C30E1.4(non)pos-1",
                                "C30E1.4(non)L4440",
                                "chup-1(non)pos-1",
                                "chup-1(non)L4440",
                                "wild typepos-1",
                                "wild typeL4440")

#to make not_applicable circles in shape ranking 

library(forcats)
  brood$defect = fct_relevel(brood$defect,
                             "not_applicable",
                             "BOW1st4",
                             "burst1st4",
                             "pvul1st4")

#define colors
mycolors = c("purple","darkgreen",
             "purple","darkgreen",
             "purple","darkgreen",
             "purple","darkgreen",
             "purple","darkgreen",
             "purple","darkgreen",
             "purple","darkgreen",
             "purple","darkgreen",
             "purple","darkgreen",
             "purple","darkgreen",
             "purple","darkgreen",
             "purple","darkgreen",
             "purple","darkgreen",
             "purple","darkgreen",
             "purple","darkgreen",
             "purple","darkgreen")


#Use ggplot - using boxlplot here
brood_plot = ggplot(brood,
                    aes(x = brood$Strain_RNAi, y = brood$Sum_123457,
                        fill=Strain_RNAi)) +
  scale_fill_manual (values = mycolors) +
  geom_boxplot(outlier.shape = NA, color = "black") +
  geom_jitter(width = 0, height = 0, aes(shape=factor(brood$defect))) +
  coord_flip() +
  xlab("Genotype") +
  ylab("Adult Progeny Counted") + 
  my_theme +
  theme(legend.position = "none") 

brood_plot

