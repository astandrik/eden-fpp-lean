import Lean
import Assert7

/-! Read the statements held in the environment, without applying a theorem or inserting arguments. -/
open Lean Elab Command
set_option autoImplicit false
set_option maxHeartbeats 3000000

private partial def sameBinders (x y : Expr) : Bool :=
  match x.consumeMData, y.consumeMData with
  | .forallE _ p x bi, .forallE _ q y bj
  | .lam _ p x bi, .lam _ q y bj => bi == bj && sameBinders p q && sameBinders x y
  | .app f a, .app g b => sameBinders f g && sameBinders a b
  | .letE _ a b c _, .letE _ u v w _ => sameBinders a u && sameBinders b v && sameBinders c w
  | .proj n i a, .proj m j b => n == m && i == j && sameBinders a b
  | a, b => a == b

elab "#compareWitness " actual:ident expected:ident owner:ident : command => do
  let env ← getEnv
  let read (id : Name) : CommandElabM ConstantInfo := do
    let some ci := env.find? id | throwError "missing declaration {id}"
    unless ci.isTheorem do throwError "not a theorem {id}"
    unless ci.levelParams.isEmpty do throwError "unexpected universe binder {id}"
    return ci
  let a ← read actual.getId
  let b ← read expected.getId
  let modName (n : Name) := (env.getModuleIdxFor? n).map fun idx => env.header.moduleNames[idx.toNat]!
  unless modName actual.getId == some owner.getId do throwError "wrong origin"
  unless modName expected.getId == some `Assert7 do throwError "wrong assertion module"
  unless a.type == b.type do throwError "different expression for {actual.getId}"
  unless sameBinders a.type b.type do throwError "different annotation on an argument"
  let some value := b.value? (allowOpaque := true) | throwError "absent proof term"
  unless value.consumeMData.isConstOf actual.getId do throwError "witness supplies arguments"
  IO.println s!"Exact {actual.getId} {expected.getId} {owner.getId}"

#compareWitness EdenArticle7.lower V7Audit.typed0 LowerV7
#compareWitness EdenArticle7.upper V7Audit.typed1 UpperRim7
#compareWitness EdenArticle7.bounds V7Audit.typed2 ArticleRim7
#compareWitness EdenArticle7.input_21554 V7Audit.typed3 LowerV7
#compareWitness EdenArticle7.input_1329 V7Audit.typed4 UpperRim7
#compareWitness EdenArticle7.input_bounds V7Audit.typed5 ArticleRim7
#compareWitness EdenArticle7.strict V7Audit.typed6 ArticleRim7
#compareWitness EdenArticle7.million V7Audit.typed7 ArticleRim7
#compareWitness EdenArticle7.marginals V7Audit.typed8 ArticleRim7
#compareWitness EdenArticle7.earlier_windows V7Audit.typed9 ArticleRim7
#compareWitness EdenArticle7.effective V7Audit.typed10 Conclude7
#compareWitness EdenArticle7.converges V7Audit.typed11 Conclude7
#compareWitness EdenArticle7.joint_rim V7Audit.typed12 ArticleRim7
#compareWitness EdenDistance.uniform_theorem V7Audit.typed13 DistanceTheorem
