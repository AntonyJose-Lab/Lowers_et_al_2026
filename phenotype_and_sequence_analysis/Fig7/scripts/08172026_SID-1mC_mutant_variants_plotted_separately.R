#replotting SID-1::mCherry head quantification as integrated density instead of mean 

#unc-22 feed
# Load Packages ####
pacman::p_load(pacman, tidyverse, readr, effectsize)

### Set plot themes HRA paper
my_theme <- theme(panel.background = element_blank(),
                  panel.grid = element_blank(),
                  axis.line = element_line(linetype = 1, size = 0.5, lineend="round"),
                  axis.title = element_text(family = "Helvetica", face = "plain", colour = "black", size = 8),
                  axis.ticks = element_line(size = 0.5), axis.ticks.length = unit(.2, "cm"),
                  axis.text = element_text(family = "Helvetica", face = "plain", colour = "black", size = 8))


#split SID-1::mCherry quantification into mutants vs tag variants with controls replotted bewteen graphs 
quantmC = read_csv("phenotype_and_sequence_analysis/Fig7/data_CSVs/08172026_SID-1mC_mutant_variants_with_controls_replotted_only_data_from_06182026.csv")

quantmC$genotype = fct_relevel(quantmC$genotype,
                             "wild type",
                             "SID-1::mC",
                             "R172W/A173T",
                             "S536I")


mycolors = c("black", "azure4", "darkslategrey",
             "azure4", "darkslategrey", 
             "orange")


#Use ggplot - using boxlplot here
ggplot(quantmC,
       aes(x = quantmC$genotype, y = quantmC$IntDen, color=quantmC$Strain)) +
  #scale_fill_manual (values = mycolors) +
  geom_boxplot(outlier.shape = NA, color = "black") +
  geom_jitter(height = 0, width = 0.2) +
  coord_flip() +
  xlab("strain") +
  ylab("a.u.") + 
  my_theme +
  scale_color_manual (values = mycolors) +
  theme(legend.position = "none") +
  scale_y_continuous(limits = c(-0.01, 7e+06),  expand = c(0, 0)) 


#B-H correction on Intden t-tests (previously plotted mean grey value)

#order: 
    #AMJ1438 vs. N2
    #AMJ1438 vs AMJ1850
    #AMJ1438 vs AMJ1483 
    #AMJ1438 vs AMJ2065/AMJ2066
    #AMJ1438 vs AMJ2145/AMJ2146

pvalues = c(0.00000000000000000048,
            0.48626257703929300000,
            0.88265660989007600000,
            0.00000000000000000046,
            0.00000000192816388851)


fdrs<-p.adjust(pvalues, method="BH")
print(fdrs)
#[1] 1.200000e-18 6.078282e-01 8.826566e-01 1.200000e-18 3.213606e-09

#intden cohen's d
AMJ1438 = c(4232908.487,
            4104041.552,
            4219398.773,
            4290782.29,
            4504845.12,
            4593127.764,
            5183937.723,
            3897657.361,
            4849078.272,
            4512515.995,
            4857746.468,
            5243567.281,
            5178164.91,
            5601214.708,
            4928520.63,
            4496783.01,
            4718155.814,
            5353877.934,
            5041737.79,
            5118007.53,
            5060495.559,
            5796880.113)

N2 = c(2257194.535,
       2726221.411,
       2541259.089,
       2408259.191,
       2652990.591,
       2368161.388,
       2670406.551,
       2771523.58,
       2561748.116,
       2374318.167,
       2496565.951,
       2531211.57,
       2637362.49,
       2795718.406,
       2585658.737,
       2260882.738,
       2822373.64,
       2883451.26,
       2266763.712,
       2362084.497,
       2882329.11,
       3770495.406)

AMJ2065AMJ2066 = c(2584731.099,
                    2512568.897,
                    2596687.723,
                    2605364.09,
                    2428780.333,
                    2441255.676,
                    2563136.443,
                    2329212.496,
                    2545654.672,
                    2435263.374,
                    2794717.804,
                    2536980.738,
                    2365396.448,
                    2824901.456,
                    2591495.326,
                    2773156.655,
                    2293895.72,
                    2126968.016,
                    2062402.675,
                    1996504.326,
                    2548808.526,
                    1951426.736)

AMJ2145AMJ2146 = c(3293629.148,
                    3438358.472,
                    3499136.925,
                    3561709.262,
                    3579588.029,
                    3789312.071,
                    4105727.842,
                    3938294.857,
                    3853302.923,
                    3722796.704,
                    4073707.365,
                    3497389.412,
                    3833721.265,
                    3873930.797,
                    3667893.016,
                    4184134.23,
                    4177991.111,
                    3995225.592,
                    3739797.374,
                    4200904.209,
                    3776400.174,
                    4119397.53)


cohens_d(AMJ1438, N2)
#Cohen's d |       95% CI
#------------------------
#  5.20      | [3.94, 6.45]

cohens_d(AMJ1438, AMJ2065AMJ2066)
#Cohen's d |       95% CI
#------------------------
#  6.02      | [4.60, 7.42]

cohens_d(AMJ1438, AMJ2145AMJ2146)
#Cohen's d |       95% CI
#------------------------
#  2.49      | [1.69, 3.28]





