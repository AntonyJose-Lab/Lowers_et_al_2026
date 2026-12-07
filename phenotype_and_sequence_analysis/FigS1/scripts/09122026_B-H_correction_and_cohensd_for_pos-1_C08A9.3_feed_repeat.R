#B-H correction and cohen's d for repeat pos-1 feed looking at C08A9.3 single mutants only
#		p-value
#L4440 vs pos-1 AMJ1159		0.313138834
#L4440 vs pos-1 AMJ1761		2.97726E-21
#L4440 vs pos-1 AMJ1762		2.89093E-08
#L4440 vs pos-1 AMJ1763		1.56992E-15
#L4440 vs pos-1 N2		6.95718E-26
pvalues<-c(0.313138834,
           2.97726E-21,
           2.89093E-08,
           1.56992E-15,
           6.95718E-26)
fdrs<-p.adjust(pvalues, method="BH")
print(fdrs)
#[1] 3.131388e-01 7.443150e-21 3.613663e-08 2.616533e-15 3.478590e-25


# Load Packages ####
pacman::p_load(pacman, tidyverse, readr, effectsize)

#load datasets for specific comparison
L4440 = read_csv("phenotype_and_sequence_analysis/FigS1/data_CSVs/09122026_for_effect_size_pos-1_C08A93_repeat/N2_L4440_C08A9.3(non)_3isolates_pos-1feed_ended0714202.csv")
pos = read_csv("phenotype_and_sequence_analysis/FigS1/data_CSVs/09122026_for_effect_size_pos-1_C08A93_repeat/N2_pos-1_C08A9.3(non)_3isolates_pos-1feed_ended0714202.csv")
#calculate cohen's d
cohens_d(pos$`full_brood1-4`, L4440$`full_brood1-4`)
#Cohen's d |         95% CI
#--------------------------
#  -4.71     | [-5.55, -3.87]


L4440 = read_csv("phenotype_and_sequence_analysis/FigS1/data_CSVs/09122026_for_effect_size_pos-1_C08A93_repeat/AMJ1761_L4440_C08A9.3(non)_3isolates_pos-1feed_ended07142025.csv")
pos = read_csv("phenotype_and_sequence_analysis/FigS1/data_CSVs/09122026_for_effect_size_pos-1_C08A93_repeat/AMJ1761_pos-1_C08A9.3(non)_3isolates_pos-1feed_ended07142025.csv")
#calculate cohen's d
cohens_d(pos$`full_brood1-4`, L4440$`full_brood1-4`)
#Cohen's d |          95% CI
#---------------------------
#  -8.89     | [-10.92, -6.85]


L4440 = read_csv("phenotype_and_sequence_analysis/FigS1/data_CSVs/09122026_for_effect_size_pos-1_C08A93_repeat/AMJ1762_L4440_C08A9.3(non)_3isolates_pos-1feed_ended07142025.csv")
pos = read_csv("phenotype_and_sequence_analysis/FigS1/data_CSVs/09122026_for_effect_size_pos-1_C08A93_repeat/AMJ1762_pos-1_C08A9.3(non)_3isolates_pos-1feed_ended07142025.csv")
#calculate cohen's d
cohens_d(pos$`full_brood1-4`, L4440$`full_brood1-4`)
#Cohen's d |         95% CI
#--------------------------
#  -2.70     | [-3.53, -1.84]


L4440 = read_csv("phenotype_and_sequence_analysis/FigS1/data_CSVs/09122026_for_effect_size_pos-1_C08A93_repeat/AMJ1763_L4440_C08A9.3(non)_3isolates_pos-1feed_ended0714202.csv")
pos = read_csv("phenotype_and_sequence_analysis/FigS1/data_CSVs/09122026_for_effect_size_pos-1_C08A93_repeat/AMJ1763_pos-1_C08A9.3(non)_3isolates_pos-1feed_ended0714202.csv")
#calculate cohen's d
cohens_d(pos$`full_brood1-4`, L4440$`full_brood1-4`)
#Cohen's d |         95% CI
#--------------------------
#  -6.79     | [-8.38, -5.18]

               