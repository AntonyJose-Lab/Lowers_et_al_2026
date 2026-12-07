# SID-1, unlike its paralogs, supports import of double-stranded RNA and mutating its residues can alter its levels <i>in vivo</i>

Victoria A. Lowers<sup>1</sup>, Wesley C. DeMontigny<sup>1</sup>, Rowan A. Cain<sup>1</sup>, and Antony M. Jose<sup>1</sup>

<sup>1</sup>Department of Cell Biology and Molecular Genetics, University of Maryland, College Park, USA.

<sup>*</sup>Corresponding author email:  amjose@umd.edu

This paper evaluates the response of <i>C. elegans </i> animals to imported double-stranded RNA when (Systemic RNA Interference Defective) SID-1 and/or its paralogs are mutated, when animals are in the dauer stage, when SID-1 is tagged with a fluorescent protein at certain positions, and when a number of SID-1 residues are altered. Measures of fluroescence from animals carrying SID-1 tagged variants are computed. An <i>in silico</i> screen for residues that increase the confidence of AlphaFold3-predicted interactions between SID-1 and double-stranded RNA is reported. The phylogenetic relationships between SID-1 family proteins are reported.  

The R/Fiji scripts used for analyzing gene silencing, sequence analysis, and fluorescent imaging data, and the shell commands/python scripts used for the phylogenetic analysis of SID-1 and the AlphaFold3  screen are included here. 

Please change paths in all code as needed before use.

## Project Structure 
- `phenotype_and_sequence_analysis/`: Assessments of gene silencing and fluorescence intensity (Author: VAL)
    - This folder includes subfolders corresponding to each figure in the preprint, including the processed data files for plotting and the R codes used to visualize the data. Fiji macros used to quantify image data and an excel sheet for calculating statistics on single proportions are also included. Open R code from within `Lowers_et_al_2026.Rproj` to preserve relative paths to sample data. 

- `phylogenetic_analysis/`: Phylogenetic analysis of SID-1 proteins (Author: WCD)
    - `shell_commands.sh`: Contains all of the BLAST, awk, alignment, iqtree, and miscellaneous python script commands in the order they were executed.

    - `get_celg_numbering.py`: A script to convert the site numbering of the gapped alignment of SID-1 to the original residue index. This allows for us to get the right residue index for the rates when coloring the protein in ChimeraX.

    - `fetch_protein_data.py`: Fetches some basic statistics about how many protein coding sequences are in NCBI for a given lineage.
  
    - `get_metazoan_classes.py`: Runs a blast search for SID-1 against each Metazoan class.

    - `filter_top_rate_cats.py`: Takes the estimated rates from IQ-TREE's empirical Bayesian estimator and drops the sites that are evolving extremely fast, resulting in a filtered FASTA file.

    - `generate_nonredundant_hit_file.py`: Filters BLAST results from the Metazoan database to remove isoforms and duplicate sequences. It constructs a network from an all-vs-all blast search of hits and selects singular sequences from each sub-network.

- `AlphaFold3_analysis/`: AlphaFold3 predictions using the SID-1 extracellular domain and double-stranded RNA (Author: RAC)
    - `making_jsons_brd_only.py`: Generates JSON inputs for AlphaFold3 runs containing sequences corresponding to a hpRNA and to SID-1 extracellular domain variants as defined within the script. 

    - `af3_multimer.sh` and `submit_all_af3.sh`: Initiate batches of AlphaFold3 runs on a high-performance cluster (Zaratan at UMD).

    - `af3_buried_area_iptm.py`: Calculates buried area based on a specified distance and confidence metric and ipTM for each AlphaFold3 result and exports these values to a .csv file. 

    - `to_plot_buriedarea_v_ipTM.R`: Plots the buried area with respect to ipTM (both calculated in `af3_buried_area_iptm.py`) in R. 



