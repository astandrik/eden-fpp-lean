"""Explicit counterexample to the printed scale on README line 135."""
import sys
from pathlib import Path
import json
assert __debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here))
from controls import D, AUXROT, form, k_map, p_map, vatom, raw_contact
from witness import SRC
p=(SRC/'README.md').read_text().splitlines()
s=(SRC/'run.py').read_text().splitlines()
assert '-4D^5 Z_i a' in p[134] and 'D**3 * za[i]' in s[538]
limit=json.loads((here/'verify.json').read_bytes())['contacts']['peak']
def skew_numerator(i,j,a,b):
    h,m=i
    return 4*D**3*form(a,k_map(p_map(b),j),h,AUXROT[m],-1)
def witness():
    i=j=(0,1)
    for x in range(-4,5):
        for y in range(-4,5):
            a=vatom(x,-1);b=vatom(y,+1)
            z=skew_numerator(i,j,a,b)+skew_numerator(j,i,b,a)
            point=(x,-1,y,+1)
            orig=raw_contact(0,1,1,point)
            printed=orig+(D-1)*z
            if orig<=limit<printed:
                return {'d_m_n':[0,1,1],'atoms':point,'code':orig,
                        'wrong_printed_scaling':printed,'peak':limit,'z_component':z}
    raise AssertionError('missing witness')
print(json.dumps(witness(),indent=2))
