import pandas as pd

rates_df = pd.read_csv('rates.tsv', sep='\t')

positions_to_remove = [pos - 1 for pos in rates_df[rates_df['Cat'] >= 6]['Site'].tolist()]
print(positions_to_remove)

with open("phylo_hits.align.trim_auto.fasta", "r") as msa:
    with open("phylo_hits.rate_filtered_msa.fasta", "w") as output:
        sequence_buffer = ""
        for line in msa:
            if line.startswith(">"):
                # Write the previous buffered sequence to the file
                if sequence_buffer:
                    output.write(sequence_buffer + "\n")
                    sequence_buffer = ""
                output.write(line)
            else:
                stripped_line = line.strip()
                filtered_sequence = ''.join([stripped_line[i] for i in range(len(stripped_line)) if i not in positions_to_remove])
                sequence_buffer += filtered_sequence
        if sequence_buffer:
            output.write(sequence_buffer + "\n")