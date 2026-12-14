import SlackOps
import Lean.Elab.Term

/-! Select the checked conjunction of a previously proved existential.
The extracted term is elaborated at the specific type Prior k BundleNNNN.vj.
Only an Exists.intro with that exact named witness is eligible. -/
open Lean Elab Term
elab "prior% " decl:ident witness:ident : term => do
  let .thmInfo info ← getConstInfo decl.getId | throwError "expected a theorem"
  let body := info.value.consumeMData
  unless body.isAppOfArity ``Exists.intro 4 do
    throwError "not an explicit existential witness"
  unless body.getAppArgs[2]!.isConstOf witness.getId do
    throwError "different numerical witness"
  return body.appArg!
