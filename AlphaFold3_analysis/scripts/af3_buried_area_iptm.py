# af3_buried_area_iptm.py
# Run inside ChimeraX:  Tools > Run Script  (or  runscript path/to/this_file.py)
#
# For each AF3 output folder found under AF3_OUTPUTS_ROOT this script will:
#   1. Detect successful runs (have model.cif + confidences.json + summary_confidences.json)
#   2. Strip timestamps for some runs so that sid1_brd_hprna__k181r_20260414_115923
#      is reported as                sid1_brd_hprna__k181r
#   3. Read iptm from summary_confidences.json
#   4. Use ChimeraX to calculate buried surface area, exactly as in the reference
#      dimer script:
#        a. Run  alphafold contacts  with each (maxPae, distance) cutoff pair to
#           identify the interacting residues and write them to a details file
#        b. Parse that file to build atomspecs for the two sets of residues
#        c. Run  measure buriedarea  on those residue sets (not whole chains)
#        d. Parse the log to extract the buried area value
#   5. Write one row per (run x cutoff pair) to OUTPUT_CSV immediately after
#      each run, so killing ChimeraX mid-run does not lose already-processed data
#
# ── USER CONFIG ──────────────────────────────────────────────────────────────
 
AF3_OUTPUTS_ROOT = r"C:\Users\rcain\Downloads\SID1_mutations_and_dsRNA_binding\af3_outputs"
 
OUTPUT_CSV = r"C:\Users\rcain\Downloads\SID1_mutations_and_dsRNA_binding\af3_buried_area_iptm_results.csv"
 
# Probe radius for buried-area calculation (A) -- matches reference script
PROBE_RADIUS = 0.5
 
# PAE / distance cutoff pairs -- add more pairs here if needed in future
# e.g. [[5, 6], [20, 6], [30, 2]]
maxPae_distance = [[10, 6]]
 
# ── IMPORTS ───────────────────────────────────────────────────────────────────
 
import os
import re
import json
import csv
from bs4 import BeautifulSoup
from chimerax.core.commands import run
 
# ── HELPERS ───────────────────────────────────────────────────────────────────
 
_TIMESTAMP_RE = re.compile(r'_\d{8}_\d{6}$')
 
 
def strip_timestamp(name):
    """Remove a trailing _YYYYMMDD_HHMMSS suffix from a folder name."""
    return _TIMESTAMP_RE.sub('', name)
 
 
def is_successful_run(folder):
    """
    A run is successful when it contains _model.cif, _confidences.json
    (not the summary variant), and _summary_confidences.json.
    Failed runs only have a data.json.
    """
    files = os.listdir(folder)
    has_model_cif            = any(f.endswith('_model.cif') for f in files)
    has_confidences          = any(f.endswith('_confidences.json') and
                                   not f.endswith('_summary_confidences.json') for f in files)
    has_summary_confidences  = any(f.endswith('_summary_confidences.json') for f in files)
    return has_model_cif and has_confidences and has_summary_confidences
 
 
def find_file(folder, suffix, exclude_suffix=None):
    """Return the first file in folder whose name ends with suffix, or None."""
    for f in sorted(os.listdir(folder)):
        if f.endswith(suffix):
            if exclude_suffix and f.endswith(exclude_suffix):
                continue
            return os.path.join(folder, f)
    return None
 
 
def read_iptm(summary_json_path):
    """Extract the top-level 'iptm' value from a summary_confidences.json file."""
    try:
        with open(summary_json_path, 'r', encoding='utf-8') as fh:
            data = json.load(fh)
        return data.get('iptm', None)
    except Exception as e:
        print(f"  [WARN] Could not read iptm from {summary_json_path}: {e}")
        return None
 
 
def parse_interaction_details(path_txt):
    """
    Read the alphafold contacts output file (whitespace-separated, >=2 columns):
      /A:181   /B:504   15.40
    Returns (unique_A_res_list, unique_B_res_list) as lists of strings.
    """
    A_list, B_list = [], []
    seenA, seenB = set(), set()
    with open(path_txt, 'r', encoding='utf-8', errors='ignore') as fh:
        for line in fh:
            line = line.strip()
            if not line:
                continue
            parts = line.split()
            if len(parts) < 2:
                continue
            a, b = parts[0].strip(), parts[1].strip()
            if a and a not in seenA:
                seenA.add(a)
                A_list.append(a)
            if b and b not in seenB:
                seenB.add(b)
                B_list.append(b)
    return A_list, B_list
 
 
def residues_to_atomspec(res_list, model_id='#1'):
    """
    Convert list like ['/A:181', '/A:244', ...] into a ChimeraX atomspec:
      '#1/A:181,244,...'
    """
    parsed = []
    for s in res_list:
        m = re.match(r'^/([A-Za-z0-9]+):(\d+)$', str(s).strip())
        if m:
            parsed.append((m.group(1), m.group(2)))
    if not parsed:
        return None
    chain0 = parsed[0][0]
    seen, nums = set(), []
    for c, n in parsed:
        if c == chain0 and n not in seen:
            seen.add(n)
            nums.append(n)
    return f"{model_id}/{chain0}:" + ",".join(nums)
 
 
def parse_buried_area_from_log(log_path):
    """
    Parse a ChimeraX HTML log and return the buried area value as a string.
    Returns None if not found.
    """
    try:
        with open(log_path, 'r', encoding='utf-8') as fh:
            html = fh.read()
        text = "\n".join(BeautifulSoup(html, 'html.parser').stripped_strings)
        for line in text.splitlines():
            if 'Buried' in line:
                parts = line.split('=')
                if len(parts) >= 2:
                    return parts[1].strip()
        return None
    except Exception as e:
        print(f"  [WARN] Could not parse log {log_path}: {e}")
        return None
 
 
def ensure_dir(path):
    os.makedirs(path, exist_ok=True)
 
# ── DISCOVER RUNS ─────────────────────────────────────────────────────────────
 
candidate_folders = sorted([
    os.path.join(AF3_OUTPUTS_ROOT, d)
    for d in os.listdir(AF3_OUTPUTS_ROOT)
    if os.path.isdir(os.path.join(AF3_OUTPUTS_ROOT, d))
])
 
successful, skipped = [], []
for folder in candidate_folders:
    (successful if is_successful_run(folder) else skipped).append(folder)
 
print(f"Found {len(successful)} successful run(s), {len(skipped)} skipped (failed/incomplete).")
if skipped:
    print("  Skipped folders:")
    for s in skipped:
        print(f"    {os.path.basename(s)}")
 
# ── PREPARE OUTPUT ────────────────────────────────────────────────────────────
 
ensure_dir(os.path.dirname(OUTPUT_CSV))
 
csv_fields = [
    'run_label',        # normalised name (timestamp stripped)
    'max_pae',          # PAE cutoff used
    'distance',         # distance cutoff used (A)
    'iptm',             # from summary_confidences.json
    'buried_area_A2',   # A^2, from ChimeraX measure buriedarea on interacting residues
    'A_interactors',    # atomspec of chain-A residues at interface
    'B_interactors',    # atomspec of chain-B residues at interface
    'folder',           # full path to the run folder
    'notes',
]
 
rows = []
 
# Working directory for intermediate files (interaction details, logs)
work_dir = os.path.join(os.path.dirname(OUTPUT_CSV), 'af3_chimerax_work')
ensure_dir(work_dir)
 

already_done = set()
if os.path.exists(OUTPUT_CSV):
    with open(OUTPUT_CSV, 'r', newline='', encoding='utf-8') as fh:
        reader = csv.DictReader(fh)
        for row in reader:
            already_done.add((row['run_label'], str(row['max_pae']), str(row['distance'])))
    print(f"Resuming: {len(already_done)} run/cutoff combination(s) already in CSV, will skip.")
else:
    with open(OUTPUT_CSV, 'w', newline='', encoding='utf-8') as fh:
        csv.DictWriter(fh, fieldnames=csv_fields).writeheader()
 
# ── MAIN LOOP ─────────────────────────────────────────────────────────────────
 
for folder in successful:
    folder_name = os.path.basename(folder)
    run_label   = strip_timestamp(folder_name)
 
    print(f"\n{'─'*60}")
    print(f"Processing: {run_label}")
 
    cif_path          = find_file(folder, '_model.cif')
    confidences_path  = find_file(folder, '_confidences.json',
                                  exclude_suffix='_summary_confidences.json')
    summary_conf_path = find_file(folder, '_summary_confidences.json')
 
    print(f"  cif:          {cif_path}")
    print(f"  confidences:  {confidences_path}")
    print(f"  summary_conf: {summary_conf_path}")
 
    # iptm is the same regardless of cutoff, read it once per run
    iptm_value = read_iptm(summary_conf_path) if summary_conf_path else None
    print(f"  iptm: {iptm_value}")
 
    if not cif_path or not confidences_path:
        print("  [SKIP] Missing cif or confidences file.")
        for max_pae, distance in maxPae_distance:
            row = {
                'run_label':      run_label,
                'max_pae':        max_pae,
                'distance':       distance,
                'iptm':           iptm_value if iptm_value is not None else '',
                'buried_area_A2': '',
                'A_interactors':  '',
                'B_interactors':  '',
                'folder':         folder,
                'notes':          'missing cif or confidences file',
            }
            rows.append(row)
            with open(OUTPUT_CSV, 'a', newline='', encoding='utf-8') as fh:
                csv.DictWriter(fh, fieldnames=csv_fields).writerow(row)
        continue
 
    # Loop over PAE / distance cutoff pairs (currently just [20, 6])
    for max_pae, distance in maxPae_distance:
        # Skip if this run/cutoff combo was already processed in a previous run
        if (run_label, str(max_pae), str(distance)) in already_done:
            print(f"  Skipping maxPae={max_pae} distance={distance} (already in CSV)")
            continue
        print(f"\n  Cutoff: maxPae={max_pae}  distance={distance}")
 
        base             = os.path.join(work_dir, f"{run_label}_pae{max_pae}_dist{distance}")
        path_to_residues = base + "_interaction_details"
        path_to_log      = base + "_log"
 
        buried_area_val = ''
        A_spec          = ''
        B_spec          = ''
        notes           = ''
 
        try:
            # 1. Load structure
            run(session, f"open {cif_path}")
 
            # 2. Load PAE data
            run(session, f"alphafold pae #1 file {confidences_path}")
 
            # 3. Find interacting residues and write details file
            run(session,
                f"alphafold contacts #1/A toAtoms #1/B"
                f" distance {distance}"
                f" maxPae {max_pae}"
                f" outputFile {path_to_residues}")
 
            # 4. Only proceed if contacts were found
            if os.path.exists(path_to_residues) and os.path.getsize(path_to_residues) > 0:
 
                A_list, B_list = parse_interaction_details(path_to_residues)
                A_spec = residues_to_atomspec(A_list, model_id='#1')
                B_spec = residues_to_atomspec(B_list, model_id='#1')
 
                if A_spec and B_spec:
                    # 5. Measure buried surface area on the interacting residues
                    run(session,
                        f"measure buriedarea {A_spec}"
                        f" withAtoms2 {B_spec}"
                        f" probeRadius {PROBE_RADIUS}")
                    run(session, f"log save {path_to_log}")
                    buried_area_val = parse_buried_area_from_log(path_to_log) or ''
                    print(f"    buried area: {buried_area_val}")
                else:
                    notes = 'could not build atomspecs from interaction details'
                    print(f"    [WARN] {notes}")
 
            else:
                buried_area_val = '0'
                print(f"    no contacts found -- buried area set to 0")
 
        except Exception as e:
            notes = f"ChimeraX error: {e}"
            print(f"    [ERROR] {notes}")
 
        finally:
            try:
                run(session, f"log save {path_to_log}")
            except Exception:
                pass
            run(session, "log clear")
            run(session, "close #1")
 
        row = {
            'run_label':      run_label,
            'max_pae':        max_pae,
            'distance':       distance,
            'iptm':           iptm_value if iptm_value is not None else '',
            'buried_area_A2': buried_area_val,
            'A_interactors':  A_spec or '',
            'B_interactors':  B_spec or '',
            'folder':         folder,
            'notes':          notes,
        }
        rows.append(row)
        # Write immediately -- safe to kill ChimeraX at any point
        with open(OUTPUT_CSV, 'a', newline='', encoding='utf-8') as fh:
            csv.DictWriter(fh, fieldnames=csv_fields).writerow(row)
 
# ─────────────────────────────────────────────────────────────────────────────
 
print(f"\n{'─'*60}")
print(f"Done.  Results written to:\n  {OUTPUT_CSV}")
print(f"Successful runs processed : {len(successful)}")
print(f"Runs skipped (failed)     : {len(skipped)}")