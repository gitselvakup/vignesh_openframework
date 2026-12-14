"""Robot Framework library converted from dataProvider.js.

Usage in a .robot / .resource file:
    Library    ${CURDIR}/../utils/DataProvider.py
"""
import csv
import json
from pathlib import Path


class DataProvider:

    def get_test_data_from_json(self, file_path):
        """Returns a list of dictionaries read from a JSON file."""
        with open(file_path, "r", encoding="utf-8") as f:
            return json.load(f)

    def get_test_data_from_csv(self, file_path):
        """Returns a list of dictionaries read from a CSV file (first row = column names)."""
        absolute_path = Path(file_path).resolve()
        with open(absolute_path, "r", encoding="utf-8", newline="") as f:
            reader = csv.DictReader(f)
            return [row for row in reader if any(v.strip() for v in row.values() if v)]
