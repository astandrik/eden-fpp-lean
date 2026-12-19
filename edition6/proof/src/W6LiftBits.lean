import W6BareSheet
import W6Recode

set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 50000
set_option exponentiation.threshold 21000000
namespace Bridge1184
open Finset

def tree : Serial1184.Aligned1184.Tree → Aligned1184.Tree
  | .tip => .tip
  | .node l r => .node (tree l) (tree r)

theorem tree_size (t : Serial1184.Aligned1184.Tree) :
    t.size = (tree t).size := by
  induction t with
  | tip => rfl
  | node l r a b => rw [tree,Serial1184.Aligned1184.Tree.size,Aligned1184.Tree.size,a,b]

theorem gather (step : ℕ) (f : ℕ → ℤ) (t : Serial1184.Aligned1184.Tree) (i : ℕ) :
    Serial1184.Aligned1184.collect step f t i =
      Aligned1184.collect step f (tree t) i := by
  induction t generalizing i with
  | tip => rfl
  | node l r a b =>
    rw [tree,Serial1184.Aligned1184.collect,Aligned1184.collect,a,b,tree_size]

theorem recast :
    tree Serial1184.Aligned1184.whole = Aligned1184.whole := by
  rfl

theorem repeat_id : Serial1184.Aligned1184.repeatWord = Aligned1184.repeatWord := by
  funext n x k
  induction k with
  | zero => rfl
  | succ k h => rw [Serial1184.Aligned1184.repeatWord,Aligned1184.repeatWord,h]

theorem peak_id : Serial1184.Aligned1184.peakNat = Aligned1184.peakNat := by
  funext x k
  induction k with
  | zero => rfl
  | succ k h => rw [Serial1184.Aligned1184.peakNat,Aligned1184.peakNat,h]; rfl

theorem widen_id : Serial1184.Aligned1184.widen = Aligned1184.widen := rfl

theorem cost_id : Serial1184.Aligned1184.cost = Aligned1184.cost := by
  funext f d e j
  unfold Serial1184.Aligned1184.cost Aligned1184.cost
  rw [peak_id,repeat_id,widen_id]
  rfl

theorem sheet_id : Serial1184.Aligned1184.unitCost = Aligned1184.unitCost := by
  funext f d e
  rw [Serial1184.Aligned1184.unitCost,Aligned1184.unitCost,cost_id,gather,recast]
  rfl

theorem decision_id : Serial1184.Aligned1184.aligned = Aligned1184.aligned := by
  funext p m f d e
  rw [Serial1184.Aligned1184.aligned,Aligned1184.aligned,sheet_id]
  rfl

#print axioms Bridge1184.tree_size
#print axioms Bridge1184.recast
#print axioms Bridge1184.cost_id
#print axioms Bridge1184.decision_id
end Bridge1184
