"""Decode only literal data, bounded decompression of the pinned source."""
from pathlib import Path
import base64, hashlib, lzma, json, re
root=Path(__file__).resolve().parents[1]
def sha(b):return hashlib.sha256(b).hexdigest()
def load(b):
    def uniq(kv):
        assert len(kv)==len(dict(kv))
        return dict(kv)
    def reject(x):raise ValueError(x)
    return json.loads(b,object_pairs_hook=uniq,parse_float=reject,parse_constant=reject)
def spare(p,b):
    if not p.exists():
        with p.open('xb') as f:f.write(b)
    assert p.read_bytes()==b
