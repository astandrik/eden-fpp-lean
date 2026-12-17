import NextWProof

/-! Width and sign predicates stay unchanged. No global equality of clipped
operators on unrestricted inputs is asserted or needed. -/
namespace Memo897.NextW
open Arithmetic897 Accelerate897 Finset
set_option autoImplicit false
set_option maxHeartbeats 2200000
set_option maxRecDepth 60000

def Correct (op : Action) : Prop :=
  ∀ v : Nat, v < 8 → ∀ i : Int, -33 ≤ i → i < 45 →
    ∀ f : Sig, Supported f → op v i f = trueRight v f i

theorem full_band (q : RightTable) (v : Nat) (hv : v < 8)
    (ok : checkBand q v 0 78 = true) (i : Int) (hl : -33 ≤ i) (hh : i < 45)
    (f : Sig) (hf : Supported f) :
    applyForm (q v i) f = trueRight v f i := by
  have hi : (i+33).toNat < 78 := by omega
  unfold checkBand at ok
  have claim := List.all_eq_true.mp ok _ (List.mem_range.mpr hi)
  have back : ((0:Nat):Int) + ((i+33).toNat:Int) - 33 = i := by omega
  change checkRow v (((0:Nat):Int) + ((i+33).toNat:Int) - 33)
    (q v (((0:Nat):Int) + ((i+33).toNat:Int) - 33)) = true at claim
  rw [back] at claim
  exact checkRow_sound v hv i _ claim f hf

theorem no_vertical (v u : Nat) (d : Int) (hd : d ≤ -4) (f : Sig) (i : Int) :
    evalVert v u d f i = 0 := by
  rw [evalVert,Packed897.tot_span]
  refine Finset.sum_eq_zero fun j hj => ?_
  have hj0 := (Finset.mem_Ico.mp hj).1
  have ht : d-j ≤ -(depth:Int) := by unfold depth; omega
  split
  · simp [evalDelta,ht]
  · rfl

theorem permute_right (op : Action) (ok : Correct op) (v u : Nat) (d : Int)
    (f : Sig) (hf : Supported f) :
    permute op v u d false f = linearDiff v u d false f := by
  funext i
  by_cases good : v < 8 ∧ -33 ≤ i ∧ i < 45
  · simp only [permute,Bool.false_eq_true,if_false,if_pos good,
      ok v good.1 i good.2.1 good.2.2 f hf]
    unfold trueRight linearDiff
    rw [no_vertical v 0 (-4) (by decide)]
    by_cases hd : d ≤ -4
    · rw [if_pos hd, no_vertical v u d hd]
      ring
    · rw [if_neg hd]
      ring
  · simp only [permute,Bool.false_eq_true,if_false,if_neg good]

theorem run_eq (op : Action) (ok : Correct op) : runSparse op = slabFactored := by
  funext d u v
  let bind (right : Sig) := runWith (fun _ _ _ _ _ => right) hitK hitB factored d u v
  exact congrArg bind (permute_right op ok v u (-(d:Int)) (hitB d u) (supported_hit d u))

theorem run_original (op : Action) (ok : Correct op) : runSparse op = slab :=
  (run_eq op ok).trans slabFactored_eq

theorem batch_original (op : Action) (ok : Correct op) : gather (runSparse op) = batch :=
  congrArg gather (run_original op ok)

#print axioms permute_right
#print axioms run_eq
#print axioms run_original
#print axioms batch_original
end Memo897.NextW
