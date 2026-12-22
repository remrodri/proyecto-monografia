import csv
import re
import unicodedata
from difflib import SequenceMatcher
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
REGIONAL = ROOT / "evidence/literature-searches/2026-11-11/regional/redalyc-first-page-candidates.csv"
OPENALEX = ROOT / "evidence/literature-searches/2026-11-10/openalex-definitive/definitive-deduplicated-v2.csv"
OUTPUT = ROOT / "evidence/literature-searches/2026-11-11/regional/regional-openalex-reconciliation.csv"


def normalize_title(value: str) -> str:
    decomposed = unicodedata.normalize("NFKD", value or "")
    ascii_text = "".join(character for character in decomposed if not unicodedata.combining(character))
    words = re.findall(r"[a-z0-9]+", ascii_text.lower())
    return " ".join(words)


def token_jaccard(left: str, right: str) -> float:
    left_tokens = set(left.split())
    right_tokens = set(right.split())
    if not left_tokens or not right_tokens:
        return 0.0
    return len(left_tokens & right_tokens) / len(left_tokens | right_tokens)


with REGIONAL.open(encoding="utf-8-sig", newline="") as file:
    regional_rows = list(csv.DictReader(file))

with OPENALEX.open(encoding="utf-8-sig", newline="") as file:
    openalex_rows = list(csv.DictReader(file))

openalex_normalized = [(row, normalize_title(row["title"])) for row in openalex_rows]
output_rows = []

for regional in regional_rows:
    normalized = normalize_title(regional["title"])
    best = None
    for candidate, candidate_normalized in openalex_normalized:
        sequence_score = SequenceMatcher(None, normalized, candidate_normalized).ratio()
        jaccard_score = token_jaccard(normalized, candidate_normalized)
        combined_score = max(sequence_score, jaccard_score)
        if best is None or combined_score > best[0]:
            best = (combined_score, sequence_score, jaccard_score, candidate)

    combined_score, sequence_score, jaccard_score, candidate = best
    if normalized == normalize_title(candidate["title"]):
        match_class = "exact-title"
    elif combined_score >= 0.90:
        match_class = "probable-title-match"
    elif combined_score >= 0.75:
        match_class = "possible-title-match"
    else:
        match_class = "no-title-match"

    output_rows.append(
        {
            "execution_id": regional["execution_id"],
            "rank": regional["rank"],
            "regional_title": regional["title"],
            "regional_url": regional["url"],
            "normalized_title": normalized,
            "nearest_openalex_id": candidate["openalex_id"],
            "nearest_openalex_title": candidate["title"],
            "nearest_openalex_year": candidate["year"],
            "nearest_openalex_doi": candidate["doi"],
            "sequence_similarity": f"{sequence_score:.4f}",
            "token_jaccard": f"{jaccard_score:.4f}",
            "maximum_similarity": f"{combined_score:.4f}",
            "match_class": match_class,
        }
    )

OUTPUT.parent.mkdir(parents=True, exist_ok=True)
with OUTPUT.open("w", encoding="utf-8-sig", newline="") as file:
    writer = csv.DictWriter(file, fieldnames=output_rows[0].keys())
    writer.writeheader()
    writer.writerows(output_rows)

print(f"regional_rows={len(regional_rows)}")
print(f"openalex_rows={len(openalex_rows)}")
for match_class in ("exact-title", "probable-title-match", "possible-title-match", "no-title-match"):
    print(f"{match_class}={sum(row['match_class'] == match_class for row in output_rows)}")
