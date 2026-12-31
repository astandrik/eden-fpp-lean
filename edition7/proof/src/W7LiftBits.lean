import W7BareSheet
import W7Recode

set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 50000
set_option exponentiation.threshold 21000000
namespace Bridge1329
open Finset

def tree : Serial1329.Aligned1329.Tree → Aligned1329.Tree
  | .tip => .tip
  | .node l r => .node (tree l) (tree r)

theorem tree_size (t : Serial1329.Aligned1329.Tree) :
    t.size = (tree t).size := by
  induction t with
  | tip => rfl
  | node l r a b => rw [tree,Serial1329.Aligned1329.Tree.size,Aligned1329.Tree.size,a,b]

theorem gather (step : ℕ) (f : ℕ → ℤ) (t : Serial1329.Aligned1329.Tree) (i : ℕ) :
    Serial1329.Aligned1329.collect step f t i =
      Aligned1329.collect step f (tree t) i := by
  induction t generalizing i with
  | tip => rfl
  | node l r a b =>
    rw [tree,Serial1329.Aligned1329.collect,Aligned1329.collect,a,b,tree_size]

theorem recast :
    tree Serial1329.Aligned1329.whole = Aligned1329.whole := by
  rfl

theorem repeat_id : Serial1329.Aligned1329.repeatWord = Aligned1329.repeatWord := by
  funext n x k
  induction k with
  | zero => rfl
  | succ k h => rw [Serial1329.Aligned1329.repeatWord,Aligned1329.repeatWord,h]

theorem peak_id : Serial1329.Aligned1329.peakNat = Aligned1329.peakNat := by
  funext x k
  induction k with
  | zero => rfl
  | succ k h => rw [Serial1329.Aligned1329.peakNat,Aligned1329.peakNat,h]; rfl

theorem widen_id : Serial1329.Aligned1329.widen = Aligned1329.widen := rfl

theorem cost_id : Serial1329.Aligned1329.cost = Aligned1329.cost := by
  funext f d e j
  unfold Serial1329.Aligned1329.cost Aligned1329.cost
  rw [peak_id,repeat_id,widen_id]
  rfl

theorem sheet_id : Serial1329.Aligned1329.unitCost = Aligned1329.unitCost := by
  funext f d e
  rw [Serial1329.Aligned1329.unitCost,Aligned1329.unitCost,cost_id,gather,recast]
  rfl

theorem decision_id : Serial1329.Aligned1329.aligned = Aligned1329.aligned := by
  funext p m f d e
  rw [Serial1329.Aligned1329.aligned,Aligned1329.aligned,sheet_id]
  rfl

#print axioms Bridge1329.tree_size
#print axioms Bridge1329.recast
#print axioms Bridge1329.cost_id
#print axioms Bridge1329.decision_id
end Bridge1329
