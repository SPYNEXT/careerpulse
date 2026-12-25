import csv,os
from collections import Counter
BASE=os.path.join(os.path.dirname(__file__),"..")
rows=list(csv.DictReader(open(os.path.join(BASE,"data/jobs.csv"))))
c=Counter()
for r in rows:
    for s in r["skills"].split(";"):c[s]+=1
print(c.most_common())
