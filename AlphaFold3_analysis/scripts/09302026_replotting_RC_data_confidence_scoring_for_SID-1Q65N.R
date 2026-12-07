#replotting Rowan's PAE<= 5 SID-1 AF3 mutagenesis plot 

# Load Packages ####
pacman::p_load(pacman, tidyverse, readr, effectsize)

### Set plot themes HRA paper
my_theme <- theme(panel.background = element_blank(),
                  panel.grid = element_blank(),
                  axis.line = element_line(linetype = 1, size = 0.5, lineend="round"),
                  axis.title = element_text(family = "Helvetica", face = "plain", colour = "black", size = 8),
                  axis.ticks = element_line(size = 0.5), axis.ticks.length = unit(.2, "cm"),
                  axis.text = element_text(family = "Helvetica", face = "plain", colour = "black", size = 8))


#load data frame
df = read_csv("AlphaFold3_analysis/data/af3_buried_area_iptm_results_pae5_from_RC_07312026.csv")


ggplot(df, aes(x=df$buried_area_A2, y = df$iptm, label = df$run_label...1)) +
  geom_point() + 
  geom_text(size = 2, aes(label=ifelse(df$buried_area_A2>0, 
                                    as.character(df$run_label...1), '')),
            hjust = 0, vjust = -0.5) +
  my_theme +
  expand_limits(x=0, y=0) +
  ylim(0, 1) +
  xlim(0, 350)