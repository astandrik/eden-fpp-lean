import Lean

/-! Materialise a closed natural as a literal. This elaborator returns data only.
Each cached value used in a proof must have a separate, kernel-checked equality
against the defining expression. There are no generated proof constants. -/
namespace Wide
open Lean Lean.Elab Lean.Elab.Term

elab "kernelNat%" "(" t:term ")" : term => do
  let e ← elabTermEnsuringType t (mkConst ``Nat)
  synthesizeSyntheticMVarsNoPostponing
  let e ← instantiateMVars e
  if e.hasFVar || e.hasMVar || e.hasLooseBVars then
    throwError "expected closed Nat expression"
  match Kernel.whnf (← getEnv) {} e with
  | .ok (.lit (.natVal n)) => return mkRawNatLit n
  | .ok _ => throwError "Nat expression did not reduce to a numeral"
  | .error _ => throwError "kernel could not reduce Nat expression"

end Wide
