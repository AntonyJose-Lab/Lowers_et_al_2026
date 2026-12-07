import sys
from Bio import Entrez
from time import sleep

Entrez.email = "wdemont@umd.edu"

def get_protein_count_for_taxon(taxon_id):
    try:
        handle = Entrez.esearch(db="protein", term=f"txid{taxon_id}[Organism]", rettype="count")
        record = Entrez.read(handle)
        handle.close()
        return int(record["Count"]) if "Count" in record else 0
    except Exception as e:
        print(f"Error fetching data for Taxon ID {taxon_id}: {e}")
        return 0

def get_protein_counts(taxon_ids):
    counts = {}
    for taxon_id in taxon_ids:
        print(f"Fetching protein count for Taxon ID: {taxon_id}")
        count = get_protein_count_for_taxon(taxon_id)
        counts[taxon_id] = count
        sleep(0.3)  # To avoid overloading the NCBI servers with rapid requests
    return counts

input_file = sys.argv[1]

try:
    with open(input_file, 'r') as f:
        taxon_ids = [line.strip() for line in f if line.strip().isdigit()]
except FileNotFoundError:
    print(f"File not found: {input_file}")
    sys.exit(1)

protein_counts = get_protein_counts(taxon_ids)

for taxon_id, count in protein_counts.items():
    print(f"Taxon ID: {taxon_id}, Protein Count: {count}")