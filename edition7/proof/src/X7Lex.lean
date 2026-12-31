import Lean.Elab.Term

/-! A reader for large natural number constants written as little-endian
blocks. It produces a numeral only. Every numerical identity and sign
obligation is checked separately by the kernel. -/
namespace Raw1329.Lex
set_option autoImplicit false

elab "edenSevenNat[" width:num ";" xs:num,* "]" : term => do
  let w := width.getNat
  let blocks := xs.getElems
  if w = 0 || w > 23680 || blocks.size > 2048 then
    throwError "unsupported block dimensions"
  let bound := 1 <<< w
  let mut result := 0
  for x in blocks.reverse do
    let y := x.getNat
    if y ≥ bound then throwError "digit exceeds the selected radix"
    result := (result <<< w) + y
  return Lean.mkRawNatLit result

theorem ascending : edenSevenNat[4;1,2,3,4] = 0x4321 := by decide +kernel
theorem zero_inside : edenSevenNat[8;255,0,1,0] = 65791 := by decide +kernel
end Raw1329.Lex
#print axioms Raw1329.Lex.ascending
#print axioms Raw1329.Lex.zero_inside
