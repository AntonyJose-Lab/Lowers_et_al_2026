import networkx as nx
from Bio import SeqIO

graph = nx.Graph()

with open('duplicate_hits.m8', 'r') as file:
    for line in file:
        parts = line.strip().split('\t')
        if len(parts) >= 2:
            graph.add_edge(parts[0], parts[1])

fasta_sequences = SeqIO.to_dict(SeqIO.parse('full_hits.fasta', 'fasta'))

selected_sequences = {}
for component in nx.connected_components(graph):
    longest_seq = None
    max_length = 0
    for node in component:
        seq = fasta_sequences.get(node)
        if seq and len(seq) > max_length:
            longest_seq = seq
            max_length = len(seq)
    if longest_seq:
        selected_sequences[longest_seq.id] = longest_seq

for seq_id, seq in fasta_sequences.items():
    if seq_id not in graph:
        selected_sequences[seq_id] = seq

with open('nonredundant_hits.fasta', 'w') as output_file:
    SeqIO.write(selected_sequences.values(), output_file, 'fasta')