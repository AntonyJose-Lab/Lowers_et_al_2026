#replotting pos-1 brood size assay looking at all C08A9.3(non) isolates (assay from 7/14/25)
#combined passaged WT strain (AMJ1812) with more freshly thawed WT strain

# Load Packages ####
pacman::p_load(pacman, tidyverse, readr, ggsignif, viridis, dplyr)


##theme used to make format consistent across figures (removes default gray ggplot2 background, dictates font size, axis ticks, etc.)
my_theme <- theme(panel.background = element_blank(),
                  panel.grid = element_blank(),
                  axis.line = element_line(linetype = 1, size = 0.5, lineend="round"),
                  axis.title = element_text(family = "Helvetica", face = "plain", colour = "black", size = 10),
                  axis.ticks = element_line(size = 0.5), axis.ticks.length = unit(.2, "cm"),
                  axis.text = element_text(family = "Helvetica", face = "plain", colour = "black", size = 10))

#Create data frame
brood = read_csv("phenotype_and_sequence_analysis/FigS1/data_CSVs/resaved10052026forreplotting_C08A9.3(non)_3isolates_pos-1feed_ended07142025_WTs_combined.csv")

library(forcats)
brood$Strain_RNAi = fct_relevel(brood$Strain_RNAi,
                                "AMJ1159_pos-1",
                                "AMJ1159_L4440",
                                "AMJ1763_pos-1",
                                "AMJ1763_L4440",
                                "AMJ1762_pos-1",
                                "AMJ1762_L4440",
                                "AMJ1761_pos-1",
                                "AMJ1761_L4440",
                                "N2_pos-1",
                                "N2_L4440")

brood$problem_simplified = fct_relevel(brood$problem_simplified,
                            "nonenoted",
                            "BOW",
                            "external_intestine",
                            "movement",
                            "diedonside")
myshapes = c("circle", 
             "triangle", 
             "square", 
             "circle", 
             "circle")


brood$day5status = fct_relevel(brood$day5status,
                               "alive",
                               "dead",
                               "beforeday5")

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
                    aes(x = brood$Strain_RNAi, y = brood$`full_brood1-4`,
                        fill=Strain_RNAi)) +
  scale_fill_manual (values = mycolors) +
  scale_shape_manual(values = myshapes) +
  geom_boxplot(outlier.shape = NA, color = "black") +
  geom_jitter(width=0.1, aes(shape=factor(brood$problem_simplified), width = 0.1)) +
  coord_flip() +
  xlab("Genotype") +
  ylab("Adult Progeny Counted") + 
  my_theme  +
  theme(legend.position = "none")
  
brood_plot