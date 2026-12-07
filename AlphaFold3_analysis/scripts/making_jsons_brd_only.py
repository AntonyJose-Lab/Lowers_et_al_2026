#!/usr/bin/env python3
"""
Generate AlphaFold3 (AF3) JSON inputs for all valid combinations of mutations.

- Script writes JSONs into a subfolder named "af3_inputs" located next to this script file.
  Example:
    C:\\Users\\rcain\\Downloads\\SID1_mutations_and_dsRNA_binding\\af3_inputs\\

- Handles multi-option sites correctly (e.g., H134K vs H134R are mutually exclusive).
"""

from __future__ import annotations

import json
import re
from dataclasses import dataclass
from itertools import product
from pathlib import Path
from typing import Dict, List, Optional


# =========================
# 1) INPUT SEQUENCES
# =========================

PROTEIN_WT = (
    "MIRVYLIILMHLVIGLTQNNSTTPSPIITSSNSSVLVFEISSKMKMIEKKLEANTVHVLRLELDQSFILDLTKVAAEIVDSSKYSKEDGVILEVTVSNGRDSFLLKLPTVYPNLKLYTDGKLLNPLVEQDFGAHRKRHRIGDPHFHQNLIVTVQSRLNADIDYRLHVTHLDRAQYDFLKFKTGQTTKTLSNQKLTFVKPIGFFLNCSEQNISQFHVTLYSEDDICANLITVPANESIYDRSVISDKTHNRRVLSFTKRADIFFTETEISMFKSFRIFVFIAPDDSGCSTNTSRKSFNEKKKISFEFKKLENQSYAVPTALM"
)

RNA = "AUUGCGUAUCCGUUACGUUCGACGUUCGCAAUCGCAAUCGUCGAUCGAUCUUCAAGAGAGAUCGAUCGACGAUUGCGAUUGCGAACGUCGAACGUAACGGAUACGCAAU"



# =========================
# 2) MUTATION OPTIONS
# =========================
# Your list (each is WTaa + position(1-based) + Mutaa):
MUTATION_OPTIONS = [
    "K136R",
    "H134K",
    "H134R",
    "H138K",
    "H138R",
    "Q65N",
    "Q174N",
    "Q192N",
    "K299R",
    "K301R",
    "K187R",
    "K179R",
    "K181R"

]


# =========================
# 3) AF3 JSON SETTINGS
# =========================
JOB_PREFIX = "sid1_brd_hpRNA"

# AF3 fields
MODEL_SEEDS = [1,2,3,4,5]      # e.g., [1,2,3,4,5] if you want multiple seeds
DIALECT = "alphafold3"
VERSION = 1

# Chain IDs
PROT_CHAIN_ID = "A"
RNA_CHAIN_ID = "B"


# =========================
# Implementation
# =========================

_MUT_RE = re.compile(r"^([A-Z])(\d+)([A-Z])$")


@dataclass(frozen=True)
class PointMutation:
    wt: str
    pos1: int  # 1-based position
    mut: str

    @staticmethod
    def parse(s: str) -> "PointMutation":
        m = _MUT_RE.match(s.strip())
        if not m:
            raise ValueError(f"Bad mutation '{s}'. Expected like 'H134K'.")
        wt, pos, mut = m.group(1), int(m.group(2)), m.group(3)
        if wt == mut:
            raise ValueError(f"Mutation '{s}' is a no-op (wt == mut).")
        return PointMutation(wt=wt, pos1=pos, mut=mut)


def apply_mutations(seq: str, muts: List[PointMutation]) -> str:
    seq_list = list(seq)
    n = len(seq_list)

    # Validate uniqueness and WT match
    seen_positions = set()
    for pm in muts:
        if not (1 <= pm.pos1 <= n):
            raise ValueError(f"Position out of range: {pm.pos1} (protein length {n})")
        if pm.pos1 in seen_positions:
            raise ValueError(
                f"Duplicate mutation position {pm.pos1} in one combo. "
                f"(e.g., H134K and H134R cannot both be selected.)"
            )
        seen_positions.add(pm.pos1)

        observed = seq_list[pm.pos1 - 1]
        if observed != pm.wt:
            raise ValueError(
                f"WT residue mismatch at position {pm.pos1}: expected '{pm.wt}', found '{observed}'. "
                f"Check that positions are 1-based for THIS exact sequence."
            )

    # Apply mutations
    for pm in muts:
        seq_list[pm.pos1 - 1] = pm.mut

    return "".join(seq_list)


def build_af3_json(name: str, protein_seq: str, hprna: str) -> dict:
    # AF3-compatible structure (protein + two RNA chains)
    return {
        "name": name,
        "sequences": [
            {"protein": {"id": [PROT_CHAIN_ID], "sequence": protein_seq}},
            {"rna": {"id": [RNA_CHAIN_ID], "sequence": hprna}},
        ],
        "modelSeeds": MODEL_SEEDS,
        "dialect": DIALECT,
        "version": VERSION,
    }


def make_label(muts: List[PointMutation]) -> str:
    if not muts:
        return "WT"
    return "__".join(f"{pm.wt}{pm.pos1}{pm.mut}" for pm in muts)


def main() -> None:
    # Output folder: a subfolder next to this script
    base_dir = Path(__file__).parent
    out_dir = base_dir / "af3_inputs_brd_only"
    out_dir.mkdir(parents=True, exist_ok=True)

    # Parse mutation options
    parsed = [PointMutation.parse(s) for s in MUTATION_OPTIONS]

    # Group options by position: each position has [WT(None), option1, option2...]
    by_pos: Dict[int, List[PointMutation]] = {}
    wt_by_pos: Dict[int, str] = {}

    for pm in parsed:
        by_pos.setdefault(pm.pos1, []).append(pm)
        if pm.pos1 in wt_by_pos and wt_by_pos[pm.pos1] != pm.wt:
            raise ValueError(
                f"Inconsistent WT residue specified at position {pm.pos1}: "
                f"saw '{wt_by_pos[pm.pos1]}' and '{pm.wt}'."
            )
        wt_by_pos[pm.pos1] = pm.wt

    positions = sorted(by_pos.keys())
    choices_per_pos: List[List[Optional[PointMutation]]] = []
    for pos in positions:
        choices_per_pos.append([None] + by_pos[pos])  # None = WT choice

    # Enumerate valid combos (cartesian product across positions)
    written = 0
    for picks in product(*choices_per_pos):
        enabled: List[PointMutation] = [pm for pm in picks if pm is not None]  # type: ignore

        label = make_label(enabled)
        name = f"{JOB_PREFIX}__{label}"

        prot_seq = PROTEIN_WT if not enabled else apply_mutations(PROTEIN_WT, enabled)
        payload = build_af3_json(name=name, protein_seq=prot_seq, hprna=RNA)

        out_file = out_dir / f"{name}.json"
        with out_file.open("w", encoding="utf-8") as f:
            json.dump(payload, f, indent=2)

        written += 1

    # Report expected count (product of choices per position)
    expected = 1
    for ch in choices_per_pos:
        expected *= len(ch)
    write_name_list(out_dir, JOB_PREFIX, choices_per_pos, positions)

    print(f"Script location : {base_dir.resolve()}")
    print(f"JSON output dir : {out_dir.resolve()}")
    print(f"Positions mutated: {positions}")
    print(f"Wrote {written} JSON file(s). Expected {expected} total combos.")
    print("Per-position choices:")
    for pos, ch in zip(positions, choices_per_pos):
        opts = ["WT"] + [f"{pm.wt}{pm.pos1}{pm.mut}" for pm in ch[1:] if pm is not None]
        print(f"  {pos}: {opts}")
def write_name_list(out_dir: Path, job_prefix: str, choices_per_pos: list, positions: list) -> None:
    """
    Write all JSON names (without .json suffix) sorted by mutation count,
    then alphabetically within each tier.
    """
    from itertools import product as iproduct

    # Collect all (n_mutations, label) pairs
    entries: list[tuple[int, str]] = []

    for picks in iproduct(*choices_per_pos):
        enabled = [pm for pm in picks if pm is not None]
        label = make_label(enabled)
        name = f"{job_prefix}__{label}"
        entries.append((len(enabled), name))

    # Sort by mutation count, then alphabetically
    entries.sort(key=lambda x: (x[0], x[1]))

    # Write grouped output
    out_file = out_dir / "name_list.txt"
    with out_file.open("w", encoding="utf-8") as f:
        current_tier = -1
        for n_muts, name in entries:
            if n_muts != current_tier:
                if current_tier != -1:
                    f.write("\n")
                tier_label = "WT (0 mutations)" if n_muts == 0 else f"{n_muts} mutation{'s' if n_muts > 1 else ''}"
                f.write(f"# --- {tier_label} ---\n")
                current_tier = n_muts
            f.write(name + "\n")

    print(f"Name list written : {out_file.resolve()}")

if __name__ == "__main__":
    main()