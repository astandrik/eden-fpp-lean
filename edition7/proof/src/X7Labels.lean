import X7Lex
import X7Bare

/-! Prices are proposals only. A 12-bit label in each 160-bit slot
chooses the single nonzero price at a given law and slide. The finite
sign theorem also accepts other choices with the same 84-bit cap. -/
namespace Raw1329.Labels
set_option autoImplicit false

private def line (source : Nat) : Nat := Id.run do
  let mut x := 0
  for i in [0:98] do
    x := (x <<< 160) ||| ((source >>> (12*(97-i))) &&& 4095)
  return x <<< 4000

private def glue : Nat → Array Nat → Nat → Nat → Nat
  | 0, rows, i, _ => rows[i]?.getD 0
  | k+1, rows, i, n =>
    if n ≤ 1 then rows[i]?.getD 0
    else
      let a := n/2
      glue k rows i a ||| (glue k rows (i+a) (n-a) <<< (23680*a))

elab "edenSevenKeys[" count:num ";" xs:num,* "]" : term => do
  let length := count.getNat
  if length = 0 || length > 875 then throwError "unsupported law count"
  let mut rows : Array Nat := #[]
  for x in xs.getElems do
    let term := x.getNat
    let n := term &&& 4095
    if n == 0 || rows.size + n > length || term ≥ 1 <<< 1188 then
      throwError "invalid label run"
    let value := line (term >>> 12)
    for _i in [0:n] do
      rows := rows.push value
  if rows.size != length then throwError "incomplete law coverage"
  return Lean.mkRawNatLit (glue 10 rows 0 length)

def rates (n labels scale k : Nat) : Nat :=
  let seed := rep 160 1 (148*n)
  let bound := seed <<< 12
  ((bound - (labels ^^^ ((k+1) * seed))) &&& bound) <<< (scale-12)
end Raw1329.Labels
#print axioms Raw1329.Labels.rates
