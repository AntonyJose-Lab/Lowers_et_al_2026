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


#pos-1 feed from 11102024 - replotting defects

#Create data frame
defects = read_csv("phenotype_and_sequence_analysis/FigS1/data_CSVs/11242024_full_sid1paralog_posfeed_defect_scoring_CIs_11242024.csv")
defects$Strain = fct_relevel(defects$Strain,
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

ggplot(defects, aes(x=defects$Strain, y=defects$Percent_intestine)) + 
  geom_bar(stat= "identity") + 
  my_theme +
  geom_errorbar(aes(ymin=defects$intestine_lower_limit, ymax=defects$intestine_upper_limit), width=.2) +
  coord_flip() +
  scale_y_continuous(limits = c(-0.1, 1.1), breaks = c(0, 0.5, 1), expand = c(0, 0)) +
  theme(legend.position = "none") 

ggplot(defects, aes(x=defects$Strain, y=defects$Percent_pvul)) + 
  geom_bar(stat= "identity") + 
  my_theme +
  geom_errorbar(aes(ymin=defects$pvul_lower_limit, ymax=defects$pvul_upper_limit), width=.2) +
  coord_flip() +
  scale_y_continuous(limits = c(-0.1, 1.1), breaks = c(0, 0.5, 1), expand = c(0, 0)) +
  theme(legend.position = "none") 

ggplot(defects, aes(x=defects$Strain, y=defects$Percent_BOW)) + 
  geom_bar(stat= "identity") + 
  my_theme +
  geom_errorbar(aes(ymin=defects$BOW_lower_limit, ymax=defects$BOW_upper_limit), width=.2) +
  coord_flip() +
  scale_y_continuous(limits = c(-0.1, 1.1), breaks = c(0, 0.5, 1), expand = c(0, 0)) +
  theme(legend.position = "none") 
