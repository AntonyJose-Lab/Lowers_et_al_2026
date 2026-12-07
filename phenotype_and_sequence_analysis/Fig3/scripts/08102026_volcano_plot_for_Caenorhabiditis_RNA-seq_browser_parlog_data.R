#plotting volcano plot from the Caenorhabiditis RNA-seq browser 
#volcano plot code from https://biostatsquid.com/volcano-plots-r-tutorial/

# Loading relevant libraries 
library(tidyverse) # includes ggplot2, for data visualization. dplyr, for data manipulation.
library(RColorBrewer) # for a colorful plot
library(ggrepel) # for nice annotations

##theme used to make format consistent across figures (removes default gray ggplot2 background, dictates font size, axis ticks, etc.)
my_theme <- theme(panel.background = element_blank(),
                  panel.grid = element_blank(),
                  axis.line = element_line(linetype = 1, size = 0.5, lineend="round"),
                  axis.title = element_text(family = "Helvetica", face = "plain", colour = "black", size = 8),
                  axis.ticks = element_line(size = 0.5), axis.ticks.length = unit(.2, "cm"),
                  axis.text = element_text(family = "Helvetica", face = "plain", colour = "black", size = 8))

#Create data frame
df = read_csv("phenotype_and_sequence_analysis/Fig3/data_CSVs/08102026_dauer_vs_L3_DGEtable_from_Caenorhabiditis_RNA-seq_browser.csv")

#code for adding colored points from https://stackoverflow.com/questions/14351608/color-one-point-and-add-an-annotation-in-ggplot2
sid <- subset(df, geneName == "sid-1")
chup <- subset(df, geneName == "chup-1")
C08 <- subset(df, geneName == "C08A9.3")
C30 <- subset(df, geneName == "C30E1.4")


# Create a basic volcano plot
ggplot(data = df, aes(x = logFC, y = -log10(BH.adj.P.Val))) +
  geom_point(colour = "grey") +
  geom_vline(xintercept = c(-1, 1), col = "#646464", linetype = 'dashed') +
  geom_hline(yintercept = -log10(0.05), col = "#646464", linetype = 'dashed') +
  my_theme +
  geom_point(data=sid, colour="magenta") +  # this adds a colored point
  geom_text(data=sid, label="sid-1", vjust=1) + # this adds a label for the colored point

  geom_point(data=chup, colour="darkgreen") +  # this adds a colored point
  geom_text(data=chup, label="chup-1", vjust=-0.5, hjust = -0.1) + # this adds a label for the colored point
  
  geom_point(data=C08, colour="orange") +  # this adds a colored point
  geom_text(data=C08, label="C08A9.3", vjust=1, hjust =-0.1) + # this adds a label for the colored point
  
  geom_point(data=C30, colour="cyan") +  # this adds a colored point
  geom_text(data=C30, label="C30E1.4", vjust=-0.5)  # this adds a label for the colored point

