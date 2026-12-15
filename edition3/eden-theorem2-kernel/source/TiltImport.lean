import TiltPair
import Lean.Elab.Term

/-! Rebuild a dependent Twin over the original checked deck.
The kernel verifies its type, including every selected tile and interval. -/
open Lean Elab Term WideRoute EdenMoment

def twinExpr (table : Expr) : Nat → Expr → TermElabM Expr
  | 0, _ => throwError "deck nesting exceeds limit"
  | d+1, e => do
    let x := e.consumeMData
    if x.isAppOfArity ``WideRoute.Deck.cut 3 then
      return mkAppN (Lean.mkConst ``EdenMoment.Twin.cut) (#[table] ++ x.getAppArgs)
    unless x.isAppOfArity ``WideRoute.Deck.merge 2 do throwError "unexpected deck node"
    let l := x.getAppArgs[0]!
    let r := x.getAppArgs[1]!
    let a ← twinExpr table d l
    let b ← twinExpr table d r
    return mkAppN (Lean.mkConst ``EdenMoment.Twin.merge) #[table,l,r,a,b]

elab "witness% " table:ident k:num decl:ident witness:ident : term => do
  let .thmInfo info ← getConstInfo decl.getId | throwError "expected a theorem"
  let body := info.value.consumeMData
  unless body.isAppOfArity ``Exists.intro 4 do throwError "expected explicit membership witness"
  let x := body.getAppArgs[2]!
  unless x.isConstOf witness.getId do throwError "wrong block witness"
  let proofs := body.appArg!.consumeMData
  unless proofs.isAppOfArity ``And.intro 4 do throwError "expected two proofs"
  let contact := proofs.getAppArgs[2]!.consumeMData
  unless contact.isAppOfArity ``WideRoute.members 5 do throwError "expected checked route"
  let v := contact.getAppArgs[0]!
  let some name := v.constName? | throwError "expected a named deck"
  let .defnInfo old ← getConstInfo name | throwError "expected a deck definition"
  let q := Lean.mkConst table.getId
  let t ← twinExpr q 16 old.value
  return mkAppN (Lean.mkConst ``EdenMoment.packet)
    #[q,mkRawNatLit k.getNat,x,v,contact.getAppArgs[2]!,contact.getAppArgs[3]!,
      t,contact.appArg!,proofs.appArg!]
