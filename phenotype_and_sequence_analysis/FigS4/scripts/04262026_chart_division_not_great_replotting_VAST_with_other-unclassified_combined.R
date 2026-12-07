#re-plotting relative proportions of taxonomic classifications in VAST results - combined other and unclassified categories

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
percentages = read_csv("phenotype_and_sequence_analysis/FigS4/data_CSVs/04262026_combined_other-unclassified_03212026_PDBtaxonomy_from_vast_8xC1_search_by_region.csv")

library(forcats)
percentages$taxonomy_subset = fct_relevel(percentages$taxonomy_subset,
                                          "other_cSID_1-660med",
                                          "other_cSID_431-570med",
                                          "other_cSID_282-299,571-660med",
                                          "other_cSID_148-281med",
                                          "Other_cSID_1-147med",
                                          "Other_PDB",
                                          "eukaryota_cSID_1-660med",
                                          "eukaryota_cSID_431-570med",
                                          "eukaryota_cSID_282-299,571-660med",
                                          "eukaryota_cSID_148-281med",
                                          "eukaryota_cSID_1-147med",
                                          "Eukaryota_PDB",
                                          "bacteria_cSID_1-660med",
                                          "bacteria_cSID_431-570med",
                                          "bacteria_cSID_282-299,571-660med",
                                          "bacteria_cSID_148-281med",
                                          "bacteria_cSID_1-147med",
                                          "Bacteria_PDB",
                                          "archaea_cSID_1-660med",
                                          "archaea_cSID_431-570med",
                                          "archaea_cSID_282-299,571-660med",
                                          "archaea_cSID_148-281med",
                                          "archaea_cSID_1-147med",
                                          "Archaea_PDB",
                                          "viruses_cSID_1-660med",
                                          "viruses_cSID_431-570med",
                                          "viruses_cSID_282-299,571-660med",
                                          "viruses_cSID_148-281med",
                                          "viruses_cSID_1-147med",
                                          "Viruses_PDB")

library(forcats)
percentages$taxonomy_classfication = fct_relevel(percentages$taxonomy_classfication,
                                                 "eukaryotes",
                                                 "bacteria",
                                                 "archaea",
                                                 "viruses",
                                                 "other")

mycolors = c("#00BA38",   "turquoise", "darkorange", "deepskyblue")


ggplot(percentages, aes(x=percentages$taxonomy_subset, y=percentages$proportion_of_total,
                        fill=percentages$structure)) + 
  geom_bar(stat= "identity") +
  facet_grid(.~percentages$taxonomy_classfication) +
  #panel_border() +
  my_theme +
  geom_errorbar(aes(ymin=percentages$lower_limit, ymax=percentages$upper_limit), width=.2) +
  coord_flip() +
  scale_y_continuous(limits = c(-0.1, 1.1), breaks = c(0, 0.5, 1), expand = c(0, 0)) +
  scale_fill_manual (values = mycolors) 


