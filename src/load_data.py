import glob, os, sqlite3
import pandas as pd

con = sqlite3.connect("olist.db")
for path in glob.glob("data/*.csv"):
    name = (os.path.basename(path)
            .replace("olist_", "")
            .replace("_dataset.csv", "")
            .replace(".csv", ""))
    df = pd.read_csv(path)
    df.to_sql(name, con, if_exists="replace", index=False)
    print(name, len(df))
con.close()