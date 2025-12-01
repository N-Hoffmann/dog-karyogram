#!/usr/bin/env python3

import argparse
import json
from bs4 import BeautifulSoup

parser = argparse.ArgumentParser(description="Extract SV counts from HTML.")
parser.add_argument("sample")
args = parser.parse_args()

sample = args.sample

html_file = f"{sample}.wf-human-sv-report.html"
json_file = f"{sample}.svs.json"

with open(html_file, "r") as f:
    soup = BeautifulSoup(f, "html.parser")

sv_counts = {}
title_to_key = {
    "Number of Insertions": "SV insertions",
    "Number of Deletions": "SV deletions",
    "Other SV types": "Other SVs"
}

for div in soup.find_all("div", class_="container-flex p-4 bg-white border rounded"):
    h3 = div.find("h3")
    p = div.find("p")
    if h3 and p:
        title = h3.get_text(strip=True)
        number_text = p.get_text(strip=True).replace(",", "")
        if title in title_to_key:
            sv_counts[title_to_key[title]] = int(number_text)

# Write JSON in a single line
with open(json_file, "w") as f:
    json.dump(sv_counts, f, separators=(',', ':'))

print(f"SV counts written to {json_file}")