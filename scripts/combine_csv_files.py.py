import pandas as pd
from pathlib import Path

raw_folder = Path(r"C:\Users\ASM\Desktop\Dency Career\Data Analytics\projects\Google Cert\Cyclistic\02_Data\Raw_CSV")

csv_files = sorted(raw_folder.glob("*.csv"))

print(f"Found {len(csv_files)} CSV files.")

dfs = []

for file in csv_files:
    print(f"Reading {file.name}...")
    dfs.append(pd.read_csv(file))

combined_df = pd.concat(dfs, ignore_index=True)

output_folder = raw_folder.parent / "Clean_Data"
output_folder.mkdir(exist_ok=True)

output_file = output_folder / "combined_trips.csv"

combined_df.to_csv(output_file, index=False)

print("\nDone!")
print(f"Rows: {len(combined_df):,}")
print(f"Saved to:\n{output_file}")