import GapViews
import GapBridge
import RimBand

/-! The SIMD formulas are tied here to the address functions of CostAddress,
including the exact upper rim, source validity and the positive-gap reserve. -/
namespace Wide.Trace
open EdenStencil EdenBaseFast
open EdenLowWire (GapOK)
open LatticeNums (G U R)
open Wide.Affine (value allLanes_full)

variable {k a i : Nat}

private theorem zero_suffix (B a i w : Nat) (hB : 0 < B) :
    hasZero B (a*B^w+i) w = hasZero B i w := by
  induction w generalizing i with
  | zero => rfl
  | succ w ih =>
    rw [hasZero,hasZero,Nat.pow_succ,← Nat.mul_assoc,
      Nat.mul_add_mod_self_right,Nat.mul_comm (a*B^w) B,Nat.mul_add_div hB,ih]

theorem selected (ha : a ≤ cut k) (hi : i < stride k 0)
    (hv : valid k (a*stride k 0+i) = true) : Wide.lane (selection k a) i = 2^80 - 1 := by
  rw [selection]
  split
  · exact allLanes_full hi
  next h =>
    rw [valid,show 6+k = (5+k)+1 by omega,has_succ] at hv
    have e := head_digit ha hi
    change (a*stride k 0+i)/(cut k+1)^(5+k)%(cut k+1) = a at e
    rw [e,beq_eq_false_iff_ne.mpr h,Bool.or_false] at hv
    have hz : hasZero (cut k+1) i (5+k) = true :=
      (zero_suffix (cut k+1) a i (5+k) (Nat.succ_pos _)).symm.trans hv
    rw [middle_lane hi,hz]
    rfl

theorem top_lt (k a i m : Nat) : EdenLowWire.top k (a*stride k 0+i) m < stride k 0 := by
  rw [top_index]
  have hB := Nat.succ_pos (cut k)
  apply EdenReads.revDigits_lt (w := 5+k) hB
  exact number_lt hB (fun _ _ _ _ ↦ Nat.lt_succ_of_le (min_le_left ..)) _

theorem actual_address (hk : k < 6) (ha : a ≤ cut k) (hi : i < stride k 0)
    (hv : valid k (a*stride k 0+i) = true) :
    Address (LatticeNums.read G) (LatticeNums.read R) (LatticeNums.read U)
      k (a*stride k 0+i) (actual k a) i := by
  refine ⟨hi,selected ha hi hv,?_,rimB_lane hk ha hi 0,?_,?_,?_,?_⟩
  · change value (band k a (G k)) i = _
    rw [value,band_lane hi]
    rfl
  · intro j _ _
    change value (upB k a j (G k)) i = _
    rw [value,upB_lane hk ha hi]
    rfl
  · intro j _ _
    let t := min (cut k) (a+j)
    change value (raisedTopB k j (rimB k 0 t (G k) (U k))) i = _
    rw [value,raisedTopB_lane hk a hi,head_digit ha hi]
    have h := rimB_lane hk (Nat.zero_le _) (top_lt k a i j) t
    rw [Nat.zero_mul,Nat.zero_add] at h
    exact h
  · intro j _ _
    exact groupedB_lane hk ha hi j 0 R
  · intro j _ _
    change margin k j = _
    unfold margin EdenLower.IntScan.Split.reserve
    rw [cut_ok]
    interval_cases k <;> rfl

theorem gap_at_level (hk : k < 6)
    (all : ∀ a ≤ cut k, Done (actual k a) (EdenBaseFast.stop k)) :
    ∀ m, 0 < m → m ≤ EdenBaseFast.stop k → ∀ n < count k, valid k n = true →
      GapOK (LatticeNums.read G) (LatticeNums.read R) (LatticeNums.read U) k n m := by
  apply gaps_of_bands
  intro a ha
  exact band_of_trace (all a ha) (fun _ hi hv ↦ actual_address hk ha hi hv)

end Wide.Trace
#print axioms Wide.Trace.selected
#print axioms Wide.Trace.top_lt
#print axioms Wide.Trace.actual_address
#print axioms Wide.Trace.gap_at_level
