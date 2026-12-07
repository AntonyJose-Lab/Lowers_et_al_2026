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
RNAi_feed = read_csv("phenotype_and_sequence_analysis/FigS1/data_CSVs/07162025_noT_bli-1_C08A9.3_individual_feed_combined_CIs.csv")

#AMJ1812 is N2 that was frozen as a stock after these CRISPR strains were generated
library(forcats)
RNAi_feed$Strain_Condition = fct_relevel(RNAi_feed$Strain_Condition,
                                         "AMJ1324_bli-1",
                                         "AMJ1763_bli1",
                                         "AMJ1762_bli1",
                                         "AMJ1761_bli1",
                                         "AMJ1812_bli1")

ggplot(RNAi_feed, aes(x=RNAi_feed$Strain_Condition, y=RNAi_feed$percent_bli)) + 
  geom_bar(stat= "identity") + 
  my_theme +
  ylab ("Fraction silenced") + 
  geom_errorbar(aes(ymin=RNAi_feed$lower_limit, ymax=RNAi_feed$upper_limit), width=.2) +
  coord_flip() +
  scale_y_continuous(limits = c(-0.1, 1.1), breaks = c(0, 0.5, 1), expand = c(0, 0)) 


#11032026 repeat of B-H correction for p-values
#individual comparisons: 
#comparison	p-value
#1812 vs 1761	0.053582869
#1812 vs 1762	4.17444E-13
#1812 vs 1763	0.638220218
#1812 vs 1324	0.00E+00


pvalues<-c(0.053582869, 4.17444E-13, 0.638220218, 0.00E+00)
fdrs<-p.adjust(pvalues, method="BH")
print(fdrs)
#[1] 7.144383e-02 8.348880e-13 6.382202e-01 0.000000e+00

