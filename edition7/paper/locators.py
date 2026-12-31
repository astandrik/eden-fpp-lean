"""Verify all printed Lean names against the indicated source trees, offline."""
import csv, hashlib, json, re, sys
from collections import Counter
from pathlib import Path
assert __debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode and sys.flags.no_site
home=Path(__file__).resolve().parent
plans={"first":"2c2d33dcdda865ea803f4e766ae66a6f72c9577a996e150ca19e437f69ca01cd",
       "current":"7fa025e07c6fb8254dee9647fb960682129c820ada8bff95ee2c59cbb1a5db32"}
def sha(f):
    assert f.is_file() and f.resolve()==f
    with f.open("rb")as stream:return hashlib.file_digest(stream,"sha256").hexdigest()

def check(first,current):
    trees=dict(supplement=home,first=first,current=current)
    docs={}
    assert first!=current
    for label,digest in plans.items():
        f=trees[label]/"inputs.json"
        assert sha(f)==digest,label
        docs[label]=json.loads(f.read_bytes())["modules"]
    source=(home/"eden-fpp-v7.tex").read_text()
    pages=source.split(r'\newpage')
    assert len(pages)==61
    printed=[(page,raw.replace(r'\_','_')) for page,text in enumerate(pages,1)
             for raw in re.findall(r'\\refmod\{([^{}]+)\}',text) if raw!='#1']
    with (home/"lean-index.tsv").open(encoding="utf-8",newline="") as f:
        rows=list(csv.DictReader(f,delimiter="\t"))
    assert len(printed)==len(rows)==219 and len(set(n for _,n in printed))==197
    assert Counter(x["source_tree"]for x in rows)==dict(first=164,current=3,supplement=52)
    for row,(page,name)in zip(rows,printed,strict=True):
        assert (int(row["pdf_page"]),row["printed"])==(page,name)
        label=row["source_tree"]
        file=trees[label]/row["file"]
        assert file.resolve().is_relative_to(trees[label])and sha(file)==row["sha256"],file
        if label!="supplement":
            assert file.relative_to(trees[label]/"src").as_posix()==row["file"].removeprefix("src/")
            mod=row["file"][4:-5].replace("/",".")
            assert docs[label][mod]["sha"]==row["sha256"]
            assert (label=="current")==(page==53)
        if row["kind"]=="module":
            assert not row["line"] and file.stem==row["full_name"]==name
        else:
            assert row["kind"]=="declaration"
            index=int(row["line"])
            assert index>0 and (row["full_name"]==name or row["full_name"].endswith("."+name))
            line=file.read_text(encoding="utf-8").splitlines()[index-1]
            assert re.search(r"\b"+re.escape(row["full_name"].split(".")[-1])+r"\b",line),(page,name,line[:80])
    print("Verified all 219 locators for 197 names against the first, current and supplementary trees.")
if __name__=="__main__":
    if len(sys.argv)!=3:
        raise SystemExit("Usage: locators.py FIRST_WORK CURRENT_WORK")
    check(*[Path(p).resolve() for p in sys.argv[1:]])
