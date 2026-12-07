from ete3 import NCBITaxa
import subprocess

ncbi = NCBITaxa()

descendants = ncbi.get_descendant_taxa(33208, intermediate_nodes=True)
taxa_info = ncbi.get_taxid_translator(descendants)
lineage_ranks = ncbi.get_rank(descendants)
metazoan_classes = {taxid: name for taxid, name in taxa_info.items() if lineage_ranks[taxid] == 'class'}

print("We found ", len(metazoan_classes), " metazoan classes")


for c in metazoan_classes:
    print("BLASTing ", metazoan_classes[c])
    blast = ["blastp", "-query", "C_elegans_SID1.faa", "-db", "nr", "-outfmt", "6", "-num_threads", "10", "-evalue", "1e-5", "-taxids", str(c), "-out", "./blast_out/nr_sid1."+str(c)+".blastp"]
    subprocess.run(blast, text=True)