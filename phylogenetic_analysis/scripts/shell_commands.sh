
nice -n 15 nohup psiblast -query ../C_elegans_SID1.faa -db ~/BLAST_Databases/MetazoaBLASTDB/ProcB_Metazoa.proteins.db.faa -evalue 1e-5 -num_iterations 3 -inclusion_ethresh 0.01 -outfmt '6 std slen' -out metazoa_search.m8 > metazoa_search.log &

awk '$13 >= 700 && !seen[$2]++ {print $2}' metazoa_search.m8 > full_hits.list

seqtk subseq ~/BLAST_Databases/MetazoaBLASTDB/ProcB_Metazoa.proteins.db.faa full_hits.list > full_hits.fasta

diamond makedb --in full_hits.fasta --db full_hits
nice -n 15 nohup diamond blastp --db full_hits.dmnd -k0 --query full_hits.fasta --outfmt 6 qseqid sseqid pident length mismatch gapopen qstart qend sstart send evalue bitscore slen --out full_all_vs_all.m8 --sensitive --evalue 1e-5 --query-cover 50 > full_all_vs_all.log &

awk '$3 >= 90 && $1 != $2 && substr($1, 1, 9) == substr($2, 1, 9)' full_all_vs_all.m8 > duplicate_hits.m8

python generate_nonredundant_hit_file.py

muscle -align phylo_hits.fasta -output phylo_hits.align.fasta

trimal -in phylo_hits.align.fasta -fasta -automated1 -out phylo_hits.align.trim_auto.fasta -colnumbering

nice -n 15 nohup iqtree2 -s phylo_hits.align.trim_auto.fasta --rate -B 1000 -T AUTO > iqtree2.tree1.log &

python filter_top_rate_cats.py

nice -n 15 nohup iqtree2 -s phylo_hits.rate_filtered_msa.fasta -B 1000 -T AUTO > iqtree2.rate_filtered.log &

awk '!/^#/' phylo_hits.align.trim_auto.fasta.rate > rates.tsv

python get_metazoan_classes.py

find ./ -type f -empty | wc -l`). I got the classes with `find ./ -type f -empty | awk -F'.' '{print $3}' > missing_classes

python fetch_protein_data.py