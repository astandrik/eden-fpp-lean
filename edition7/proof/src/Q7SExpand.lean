import Lean.Elab.Term

/-! A numeral reader for certificate data. Adjacent 96-bit input fields
are expanded into 256-bit slots. Only a natural number is returned. -/
open Lean Elab Term
namespace EdenSeven

set_option autoImplicit false
syntax "q7Panel% " num " [" num,* "]" : term
elab_rules : term
  | `(q7Panel% $num:num [$xs:num,*]) => do
    let n := num.getNat
    if n > 192 then throwError "Too many fields"
    let data := xs.getElems
    if data.size != (n+31)/32 then throwError "Wrong number of limbs"
    let mut q := 0
    for i in [:data.size] do
      let term := data[data.size-1-i]!
      if term.getNat >= 2^3072 then throwError "Limb overflow"
      q := (q <<< 3072) + term.getNat
    if q >>> (96*n) != 0 then throwError "Excess fields"
    let mut value := 0
    for i in [:n] do
      let x := (q >>> (96*i)) % 2^96
      value := value + (x <<< (256*i))
    return mkRawNatLit value

end EdenSeven
