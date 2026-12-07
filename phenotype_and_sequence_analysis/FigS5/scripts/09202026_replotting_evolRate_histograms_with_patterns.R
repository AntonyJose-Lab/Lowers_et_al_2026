#For replotting WD evolutionary rate using the same patterns as for Fig S2B
#updating residue selection from 

# Load Packages ####
pacman::p_load(pacman, tidyverse, readr, dplyr, ggpattern)

### Set plot themes HRA paper
my_theme <- theme(panel.background = element_blank(),
                  panel.grid = element_blank(),
                  axis.line = element_line(linetype = 1, size = 0.5, lineend="round"),
                  axis.title = element_text(family = "Helvetica", face = "plain", colour = "black", size = 10),
                  axis.ticks = element_line(size = 0.5), axis.ticks.length = unit(.2, "cm"),
                  axis.text = element_text(family = "Helvetica", face = "plain", colour = "black", size = 10))

#Create data frame
residues = read_csv("phenotype_and_sequence_analysis/FigS5/data_CSVs/WD_evolutionary_rates_with_Wangetal_residues_04182026.csv")

#Plot the distribution of evolutionary rates

# Draw black outline with white fill 
ggplot(residues, aes(x=evolRate)) +
  geom_histogram(binwidth=.5, colour="black", fill="white") +
  labs(x = "full SID-1",
       y = "count of residues with associated rates") +
  my_theme


# using subset function to pull highly evolved residues 
highlyevolvedsubset <- subset(residues, evolRate >= 2.75)

#to plot C-terminal TMDs and loops only 
#Create data frame
residues = read_csv("phenotype_and_sequence_analysis/FigS5/data_CSVs/07102026_wang_et_al_evolRate_313-776.csv")

#Plot the distribution of evolutionary rates

# Draw with crosshatch pattern
ggplot(residues, aes(x=evolRate)) +
  geom_histogram_pattern(binwidth=.5, colour="black", fill="white", pattern = "crosshatch", 
                         pattern_angle = 45,
                         pattern_density = 0.05,
                         pattern_spacing = .1,
                         pattern_fill = "black") +
  labs(x = "C-terminal transmembrane domains and loops",
       y = "count of residues with associated rates") +
  my_theme

#replotting ECD only 
#Create data frame
residues = read_csv("phenotype_and_sequence_analysis/FigS5/data_CSVs/1-312only_WD_evolutionary_rates_with_Wangetal_residues_04182026.csv")

#Plot the distribution of evolutionary rates

# Draw with stripes
ggplot(residues, aes(x=evolRate)) +
  geom_histogram_pattern(binwidth=.5, colour="black", fill="white", pattern = "stripe", 
                         pattern_angle = 45,
                         pattern_density = 0.05,
                         pattern_spacing = .1,
                         pattern_fill = "black") +
  labs(x = "ECD",
       y = "count of residues with associated rates") +
  my_theme

