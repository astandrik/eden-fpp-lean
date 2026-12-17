"""Check two size estimates and the last nonzero level in Section 13.
For the marked witness, read the three coefficients from the actual rebuilt file.
Requires Python 3.12 and no network access or external Python package.
"""
from pathlib import Path
from fractions import Fraction as F
import ast, hashlib, re, sys
if not (__debug__ and sys.flags.isolated and sys.flags.dont_write_bytecode):
    raise SystemExit('Use python3.12 -IB boundary.py path/to/MoreLayer.lean')
if len(sys.argv)!=2:
    raise SystemExit('Expected the reconstructed MoreLayer.lean')
p=Path(sys.argv[1])
assert p.is_file() and not p.is_symlink()
raw=p.read_bytes()
assert hashlib.sha256(raw).hexdigest()=='2f6f3ca7cde84eabe5af8cb692285280bf853b7ed1da78b2e628efac0f71feb1'
text=raw.decode()
def literal(prefix):
    line,=[x for x in text.splitlines() if x.startswith(prefix)]
    return ast.literal_eval(line[len(prefix):])
sites=literal('def sites : List Int := ')
assert sites[-1]==3*6 and len(sites)==14
seq=text.split('def seq :',1)[1].split('def T (',1)[0]
stencil={(int(i),int(j)):ast.literal_eval(row) for i,j,row in
         re.findall(r'(?m)^  \| (\d), (\d) => (\[.*\])$',seq)}
assert len(stencil)==9
for i,j in stencil:
    z=stencil[i,j]
    assert len(z)==15
    assert z[0]==z[-1]==(7363991 if (i,j)==(0,0) else 0)
k=text.split('private def wordsK0_13 : List Int := [',1)[1].split(']',1)[0].split(', ')
assert len(k)==14 and k[-1].startswith('Int.ofNat 0x')
numerator=int(k[-1].split()[-1],16)
assert numerator==9999168022305
weights=literal('def shifts : List Int := ')
assert len(weights)==8 and weights[-1]==-36*2562097895166140435700935
D,B=10**12,10**13
p0=F(stencil[0,0][0],D)
kappa=F(numerator,B)
c8=F(weights[-1],36*10**28)
def last(gap,relative):
    threshold=relative-gap
    assert threshold in (28,29)
    # The two convolutions meeting the low exterior start at threshold minus 14.
    first=threshold-14
    other=13-7
    distance=first-other
    assert distance>=8 and other==6
    if distance>8:return F(0)
    # The only surviving commutator entry uses the extreme scalar taps and
    # the last diagonal of mask zero. The other side has a single convolution.
    return -c8 * p0**2 * (1-kappa) * p0
z=last(20,48)
assert z==last(19,47)>0 and last(20,49)==last(19,48)==0
assert F(8512,10**27)<z<F(8513,10**27)
unit=36*10**15*B**3*D**5
assert (z*unit).denominator==1
assert z*unit==306442961518324164715431881111155157343255762297296127000000000000000000000000000000000000000
print('contact at (20,48) = contact at (19,47) =',z)
print('contact at (20,49) = contact at (19,48) = 0')
h=2**87*5**156
assert 2*2**72*h==16*10**156
assert 2**560+h*(2**68+1)<2**639
assert 99*10**132+54*10**124<2**446
print('PASS signed digit sizes for the two certificates')
