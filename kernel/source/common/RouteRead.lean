import RouteTiles
import Lean.Elab.Term

/-! Term elaboration only. The interval bank chooses a balanced expression
of certified tile slices. Every emitted leaf and every merge has a checked
membership theorem. There is no assumption about the metadata. -/
namespace WideRoute
open Lean Elab Term

elab "deck% " raw:ident : term => do
  let .defnInfo c ← getConstInfo raw.getId | throwError "expected a numeric definition"
  let .lit (.natVal blob) := c.value | throwError "expected a raw natural literal"
  let intervals := blob >>> (720*65536)
  let mut terms : Array Expr := #[]
  for i in [:6553] do
    let recBits := (intervals >>> (40*i)) % (1 <<< 40)
    if recBits == 0 then break
    let a := recBits % 16777216
    let len := recBits >>> 24
    let j := a / 2048
    if j >= 6567 || a%2048+len > 2048 || len == 0 then
      throwError "invalid source interval"
    let tile := Lean.mkConst (Name.str `UTile s!"t{j}")
    terms := terms.push (mkApp3 (Lean.mkConst ``Deck.cut) tile
      (mkRawNatLit (a%2048)) (mkRawNatLit len))
  for _ in [:13] do
    if terms.size <= 1 then break
    let mut next : Array Expr := #[]
    for j in [0:terms.size:2] do
      if j+1 < terms.size then
        next := next.push (mkApp2 (Lean.mkConst ``Deck.merge) terms[j]! terms[j+1]!)
      else next := next.push terms[j]!
    terms := next
  if terms.size != 1 then throwError "empty or oversized interval list"
  return terms[0]!

end WideRoute
