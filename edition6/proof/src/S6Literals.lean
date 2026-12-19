import Lean.Elab.Term

/-! Decodes only local unsigned data into ordinary kernel numerals.
No declarations, external files, or proof terms can be passed to the decoder. -/
open Lean Elab Term
namespace EdenSix
set_option autoImplicit false
syntax "edenWord% " num " [" num,* "]" : term
elab_rules : term
  | `(edenWord% $w:num [$ds:num,*]) => do
    let k := w.getNat
    if k > 300000 then throwError "Unsupported limb shift"
    let ns := ds.getElems
    if k * ns.size > 9000000 then throwError "Packet too large"
    let v := ns.foldr (fun u y ↦ u.getNat + (y <<< k)) 0
    return mkRawNatLit v

end EdenSix
