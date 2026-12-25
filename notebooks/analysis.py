import csv,os,statistics
from collections import defaultdict
BASE=os.path.join(os.path.dirname(__file__),"..")
rows=list(csv.DictReader(open(os.path.join(BASE,"data/jobs.csv"))))
print(len(rows),"jobs, median salary",statistics.median(int(r["salary_usd"]) for r in rows))
g=defaultdict(list)
for r in rows:g[r["role"]].append(int(r["salary_usd"]))
for k,v in g.items():print(k,len(v),int(statistics.median(v)))
