#08312026 plotting nre-1 feed repeat data with mutagenesis control

# Load Packages ####
pacman::p_load(pacman, tidyverse, readr, ggsignif, viridis, dplyr)


##theme used to make format consistent across figures (removes default gray ggplot2 background, dictates font size, axis ticks, etc.)
my_theme <- theme(panel.background = element_blank(),
                  panel.grid = element_blank(),
                  axis.line = element_line(linetype = 1, size = 0.5, lineend="round"),
                  axis.title = element_text(family = "Helvetica", face = "plain", colour = "black", size = 8),
                  axis.ticks = element_line(size = 0.5), axis.ticks.length = unit(.2, "cm"),
                  axis.text = element_text(family = "Helvetica", face = "plain", colour = "black", size = 8))



quant = read_csv("phenotype_and_sequence_analysis/Fig2/data_CSVs/08312026_repeat_nre-1_unc25pgfp_feed_Otsu_particle_analysis_quant.csv")


library(forcats)
quant$strain_RNAi = fct_relevel(quant$strain_RNAi,
                                     "AMJ2170_gfp",
                                     "AMJ2170_L4440i",
                                "AMJ2112_gfp",
                                "AMJ2112_L4440i",
                                     "AMJ1936_gfp",
                                     "AMJ1936_L4440i",
                                     "AMJ2072_gfp",
                                     "AMJ2072_L4440i",
                                     "AMJ8_gfp", 
                                     "AMJ8_L4440i")


mycolors = c("darkgreen", "orange","darkgreen",
             "orange","darkgreen",
             "orange","darkgreen",
             "orange","darkgreen",
             "orange","darkgreen",
             "orange")

plot_auto = ggplot(quant,
                   aes(x = quant$strain_RNAi, y = quant$count,
                       fill=quant$strain_RNAi)) +
  scale_fill_manual (values = mycolors) +
  geom_boxplot(outlier.shape = NA, color = "black") +
  #ylab("a.u.") + 
  my_theme +
  coord_flip()  +
  geom_jitter() +
  scale_y_continuous(limits = c(-0.01, 30)) +
  theme(legend.position = "none")

plot_auto


#B-H correction for IntDen t-test p-values:

#	t-test raw p-value
#AMJ8	4.47779E-12
#AMJ1936	1.08799E-09
#AMJ2072	9.47549E-10
#AMJ2112	2.01782E-09
#AMJ2170	5.87217E-06


pvalues<-c(4.47779E-12,
           1.08799E-09,
           9.47549E-10,
           2.01782E-09,
           5.87217E-06)
fdrs<-p.adjust(pvalues, method="BH")
print(fdrs)
#[1] 2.238895e-11 1.813317e-09 1.813317e-09 2.522275e-09 5.872170e-06

library(tidyverse, effectsize)

#cohen's d - moved each strain to separate csv file
df = read_csv("phenotype_and_sequence_analysis/Fig2/data_CSVs/08312026_for_cohens_d/08312026_AMJ8_nre-1_feedrepeat_forcohensd.csv")
cohens_d(count ~ strain_RNAi, data = df)
#Cohen's d |         95% CI
#--------------------------
#  -2.31     | [-2.96, -1.64]

df = read_csv("phenotype_and_sequence_analysis/Fig2/data_CSVs/08312026_for_cohens_d/08312026_AMJ1936_nre-1_feedrepeat_forcohensd.csv")
cohens_d(count ~ strain_RNAi, data = df)
#Cohen's d |         95% CI
#--------------------------
#  -1.93     | [-2.54, -1.30]

df = read_csv("phenotype_and_sequence_analysis/Fig2/data_CSVs/08312026_for_cohens_d/08312026_AMJ2072_nre-1_feedrepeat_forcohensd.csv")
cohens_d(count ~ strain_RNAi, data = df)
#Cohen's d |         95% CI
#--------------------------
#  -1.93     | [-2.54, -1.31]

df = read_csv("phenotype_and_sequence_analysis/Fig2/data_CSVs/08312026_for_cohens_d/08312026_AMJ2112_nre-1_feedrepeat_forcohensd.csv")
cohens_d(count ~ strain_RNAi, data = df)
#Cohen's d |         95% CI
#--------------------------
#  -1.83     | [-2.43, -1.22]

df = read_csv("phenotype_and_sequence_analysis/Fig2/data_CSVs/08312026_for_cohens_d/08312026_AMJ2170_nre-1_feedrepeat_forcohensd.csv")
cohens_d(count ~ strain_RNAi, data = df)
#Cohen's d |         95% CI
#--------------------------
#-1.29     | [-1.84, -0.73]

