#plotting repeat AMJ8 gfp feed with nre-1 controls 
#method #1: particle analysis post Otsu thresholding
#method #2: fluorescent quantification post Triangle thresholding 


# Load Packages ####
pacman::p_load(pacman, tidyverse, readr, smplot2)

### Set plot themes HRA paper
my_theme <- theme(panel.background = element_blank(),
                  panel.grid = element_blank(),
                  axis.line = element_line(linetype = 1, size = 0.5, lineend="round"),
                  axis.title = element_text(family = "Helvetica", face = "plain", colour = "black", size = 10),
                  axis.ticks = element_line(size = 0.5), axis.ticks.length = unit(.2, "cm"),
                  axis.text = element_text(family = "Helvetica", face = "plain", colour = "black", size = 10))


#Create data frame
quant = read_csv("phenotype_and_sequence_analysis/Fig2/data_CSVs/08052026_Otsu_thrsholded_automated_particle_analysis_repeat_gfp_feed.csv")


##theme used to make format consistent across figures (removes default gray ggplot2 background, dictates font size, axis ticks, etc.)
my_theme <- theme(panel.background = element_blank(),
                  panel.grid = element_blank(),
                  axis.line = element_line(linetype = 1, size = 0.5, lineend="round"),
                  axis.title = element_text(family = "Helvetica", face = "plain", colour = "black", size = 10),
                  axis.ticks = element_line(size = 0.5), axis.ticks.length = unit(.2, "cm"),
                  axis.text = element_text(family = "Helvetica", face = "plain", colour = "black", size = 10))

library(forcats)
quant$strain_condition = fct_relevel(quant$strain_condition,
          "AMJ2111_gfp",
            "AMJ2111_L4440",
          "AMJ2170_gfp",
            "AMJ2170_L4440",
          "AMJ1935_gfp",
            "AMJ1935_L4440",
          "AMJ2071_gfp",
            "AMJ2071_L4440",
          "AMJ8_gfpRNAi", 
            "AMJ8_L4440RNAi")


mycolors = c("darkgreen", "orange","darkgreen",
             "orange","darkgreen",
             "orange","darkgreen",
             "orange","darkgreen",
             "orange","darkgreen",
             "orange")

plot_auto = ggplot(quant,
                     aes(x = quant$strain_condition, y = quant$Count,
                       fill=quant$strain_condition)) +
  scale_fill_manual (values = mycolors) +
  geom_boxplot(outlier.shape = NA, color = "black") +
  #ylab("a.u.") + 
  my_theme +
  coord_flip()  +
  geom_jitter() +
  scale_y_continuous(limits = c(-0.01, 30)) +
  theme(legend.position = "none")

plot_auto



library(tidyverse, effectsize)


#B-H correction for Otsu thresholded nuclei counts (L4440 vs gfp):
#AMJ1935 t-test
#2.4331E-07
#AMJ2071 t-test
#9.98207E-05
#AMJ2111 t-test
#3.22916E-12
#AMJ2170 t-test
#5.85017E-13
#AMJ8 t-test
#7.74501E-07
    
pvalues<-c(2.4331E-07, 9.98207E-05, 3.22916E-12, 5.85017E-13, 7.74501E-07)
fdrs<-p.adjust(pvalues, method="BH")
print(fdrs)
# 4.055167e-07 9.982070e-05 8.072900e-12 2.925085e-12 9.681263e-07



#to calculate effect sizes - sectioned data into separate .csv files 
#Otsu AMJ1935
df = read_csv("phenotype_and_sequence_analysis/Fig2/data_CSVs/08092026_for_cohens_d/Otsu_AMJ1935_08092026.csv")
cohens_d(Count ~ strain_condition, data = df)
#Cohen's d |         95% CI
#--------------------------
#  -1.95     | [-2.69, -1.19]

df = read_csv("phenotype_and_sequence_analysis/Fig2/data_CSVs/08092026_for_cohens_d/Otsu_AMJ2071_08092026.csv")
cohens_d(Count ~ strain_condition, data = df)
#Cohen's d |         95% CI
#--------------------------
#-1.35     | [-2.01, -0.67]

df = read_csv("phenotype_and_sequence_analysis/Fig2/data_CSVs/08092026_for_cohens_d/Otsu_AMJ2111_08092026.csv")
cohens_d(Count ~ strain_condition, data = df)
#Cohen's d |         95% CI
#--------------------------
#  -3.11     | [-3.98, -2.23]

df = read_csv("phenotype_and_sequence_analysis/Fig2/data_CSVs/08092026_for_cohens_d/Otsu_AMJ2170_08092026.csv")
cohens_d(Count ~ strain_condition, data = df)
#Cohen's d |         95% CI
#--------------------------
#  -3.29     | [-4.23, -2.33]

df = read_csv("phenotype_and_sequence_analysis/Fig2/data_CSVs/08092026_for_cohens_d/Otsu_AMJ8_08092026.csv")
cohens_d(Count ~ strain_condition, data = df)
#Cohen's d |         95% CI
#--------------------------
#  -1.13     | [-1.58, -0.68]



