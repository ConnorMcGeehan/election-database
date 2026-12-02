import csv 
import sys

if len(sys.argv) != 5:
    sys.exit("Incorrect inputs")

INPUT_FILE, OUTPUT_FILE, STATE, YEAR = sys.argv[1:5]

KEEP_COLUMNS = ["county", "office", "party"]
EDIT_COLUMNS = ["candidate"]
SUFFIXES = ["jr", "jr.", "sr.", "sr", "ii", "iii", "iv", "v"]

with open(INPUT_FILE, newline="", encoding="utf-8") as infile, \
     open(OUTPUT_FILE, "w", newline="", encoding="utf-8") as outfile:

    reader = csv.DictReader(infile)
    writer = csv.writer(outfile)

    # Header: state first, then the kept columns
    writer.writerow(["state"] + KEEP_COLUMNS + ["candidate"] + ["votes"])

    for row in reader:
        # Keep only presidential rows (case/whitespace-insensitive)
        if row["office"].split()[-1].strip().lower() != "president":
            continue 

        # Keep only last name of candidate
        name = row["candidate"].strip().lower().split()
        clean_name = []
        for word in name:
            if word not in SUFFIXES:
                clean_name.append(word)
        last_name = clean_name[-1]

        writer.writerow([STATE] + [YEAR] + [row[col] for col in KEEP_COLUMNS] + [last_name] + [row["votes"]])


