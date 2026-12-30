# Event quality

How many valid, unique checkout events reach the reporting table?

![Desktop preview](preview.png)

## Run locally

Open index.html for the saved report. To regenerate, use Python 3.12 in a virtual environment and run these commands from this folder.

```sh
python -m pip install -r requirements.txt
python run.py
python test_report.py
```

The script uses NumPy seed 42 and synthetic data. results.csv contains the report rows and metrics.json contains the headline values. Run assertions are in run.py. Generated database files are local scratch. Editing the source and rerunning replaces the report.

On the first run events.jsonl is seeded if absent. To test a new snapshot replace it with newline-delimited objects containing nonnegative integer id, channel (web, app or store) and positive integer cents. Rejected line numbers go to quarantine.json.

## Implementation

Python, pandas, NumPy, SQLite

The input is a reproducible JSONL feed. Invalid IDs, channels and nonpositive cent amounts are quarantined. First valid occurrence wins. Each run replaces the snapshot in a transaction.

## Reproduce the check

Run twice with identical input and verify the same CSV and metrics. Try the filter in the saved report.

## Recorded result

Input = 1024 | Loaded = 1000 | Rejected = 24. Synthetic example only.

[Mobile capture](mobile.png) · [راهنمای فارسی](GUIDE.fa.md)

This independent portfolio sample was generated with AI assistance. It is not a commissioned client project. See LICENSE for usage terms.
