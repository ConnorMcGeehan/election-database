import csv
import glob
from collections import defaultdict

INPUT_PATTERN = "20121106__wv__general__*__precinct.csv"
OUTPUTFILE = "2012-West-Virginia.csv"
STATE = "West Virginia"
YEAR = 2012

SUFFIXES = {"jr", "jr.", "sr", "sr.", "ii", "iii", "iv", "v"}

# (county, office, party, last_name) -> total votes
totals = defaultdict(int)

for path in sorted(glob.glob(INPUT_PATTERN)):
    with open(path, newline="", encoding="utf-8") as infile:
        reader = csv.DictReader(infile)

        for row in reader:
            if "president" not in row["office"].strip().lower():
                continue

            # Keep only last name of candidate
            words = [w for w in row["candidate"].strip().lower().split()
                     if w not in SUFFIXES]
            if not words:
                continue
            last_name = words[-1]

            # Votes may be blank or contain commas
            votes = int(row["votes"].replace(",", "").strip() or 0)

            key = (row["county"], "president", row["party"], last_name)
            totals[key] += votes

with open(OUTPUTFILE, "w", newline="", encoding="utf-8") as outfile:
    writer = csv.writer(outfile)
    writer.writerow(["state", "year", "county", "office", "party", "candidate", "votes"])

    for (county, office, party, last_name), votes in sorted(totals.items()):
        writer.writerow([STATE, YEAR, county, office, party, last_name, votes])


