import X7GateMask
import Lean.Elab.Term

/-! This elaborator only builds a Nat literal. Its equality to the proved
mask definition is checked separately by the kernel in each application. -/
namespace Raw1329.Gates
set_option autoImplicit false

elab "edenSevenMask[" v:num "," a:num "," n:num "]" : term => do
  let word := v.getNat
  let base := a.getNat
  let size := n.getNat
  if base+size > 875 || word ≥ 1 <<< (44*128) then
    throwError "unsupported gate dimensions"
  let mut result := 0
  for i in [0:size] do
    let t := base+size-1-i
    result := (result <<< 23680) ||| row word t
  return Lean.mkRawNatLit result

end Raw1329.Gates
