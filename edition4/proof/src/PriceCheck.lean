import PriceEvaluation

/-! A single row of the adaptive plan tests any subset of the 156 right anchors. -/
namespace EdenPrice.Lanes
open EdenFitted
set_option autoImplicit false
set_option maxHeartbeats 2200000
set_option maxRecDepth 12000

abbrev Job := ℕ × ℕ × ℕ × ℕ

def allowance (d bits k : ℕ) : ℤ := if bits.testBit k then cap d else 2^224

def rowCheck (d : ℕ) (p : ℕ → Triple) (j : Job) : Bool :=
  let a := nodeWord01 j.2.1
  let b := nodeWord01 j.2.2.1
  let m := leftAt a true j.1
  let r := leftAt a false j.1
  FittedInt.good 156
    (seriesRec 156 (allowance d j.2.2.2) - evaluate (3*(133+d)) m r b p)

theorem allowance_bound (d bits k : ℕ) (hd : d ≤ 16) :
    |allowance d bits k| ≤ (2:ℤ)^224 := by
  unfold allowance
  split
  · unfold cap scaleT scaleQ
    rw [abs_le]
    omega
  · decide

theorem envelope_eq_on (N : ℕ) (A : ℕ → ℕ → ℤ) (m r n s n' s' : ℕ → ℤ)
    (hn : ∀ j < 399, n j = n' j) (hs : ∀ j < 399, s j = s' j) :
    envelope (Finset.range N) (Finset.range 399) A m r n s =
    envelope (Finset.range N) (Finset.range 399) A m r n' s' := by
  unfold envelope contact
  refine congrArg₂ (·+·) (congrArg₂ (·+·) (congrArg₂ (·+·) ?_ ?_) ?_) ?_
  · refine Finset.sum_congr rfl fun i _ ↦ Finset.sum_congr rfl fun j hj ↦ ?_
    rw [hn j (Finset.mem_range.mp hj)]
  · refine Finset.sum_congr rfl fun i _ ↦ ?_
    have e : (∑ j ∈ Finset.range 399, A i j*n j) =
        ∑ j ∈ Finset.range 399, A i j*n' j := by
      refine Finset.sum_congr rfl fun j hj ↦ ?_
      rw [hn j (Finset.mem_range.mp hj)]
    rw [e]
  · refine Finset.sum_congr rfl fun j hj ↦ ?_
    rw [hs j (Finset.mem_range.mp hj)]
  · refine Finset.sum_congr rfl fun i _ ↦ Finset.sum_congr rfl fun j hj ↦ ?_
    rw [hs j (Finset.mem_range.mp hj)]

theorem atAnchor (d h a : ℕ) (mid : Bool) :
    leftAt (nodeWord01 a) mid h =
      placed (localField mid) (if mid then scaleT else 0)
        (-(d:ℤ)-61) ((h:ℤ)-d-70) a := by
  funext i
  rw [left_eq (-(d:ℤ)-61),show -(d:ℤ)-61-9+h = (h:ℤ)-d-70 by omega]

theorem block_iff (d : ℕ) (A : ℕ → ℕ → ℤ) (h a k b : ℕ) :
    BlockBound d A h a k b ↔
    total (3*(133+d)) A (leftAt (nodeWord01 a) true h)
      (leftAt (nodeWord01 a) false h) (nodeWord01 b) k ≤ cap d := by
  rw [expand,atAnchor d h a true,atAnchor d h a false,
    envelope_eq_on _ _ _ _ _ _ _ _ (right_eq k b true) (right_eq k b false)]
  rfl

theorem row_sound (d : ℕ) (hd : d ≤ 16) (p : ℕ → Triple)
    (hp : ∀ i<3*(133+d), Valid (p i)) (j : Job) (ok : rowCheck d p j = true) :
    ∀ k < 156, j.2.2.2.testBit k = true →
      BlockBound d (fun i ↦ rowAt (p i)) j.1 j.2.1 k j.2.2.1 := by
  let N := 3*(133+d)
  let A := fun i ↦ rowAt (p i)
  let m := leftAt (nodeWord01 j.2.1) true j.1
  let r := leftAt (nodeWord01 j.2.1) false j.1
  let b := nodeWord01 j.2.2.1
  let pay := allowance d j.2.2.2
  have hN : N ≤ 512 := by unfold N; omega
  have hA : ∀ i<N, ∀ j<399, |A i j| ≤ (2:ℤ)^59 :=
    fun i hi ↦ (row_decoded _ (hp i hi)).2
  have he : ∀ i<N, p i = coefficients (A i) :=
    fun i hi ↦ (row_decoded _ (hp i hi)).1
  have hm : ∀ i<N, |m i| ≤ (2:ℤ)^64 := fun _ _ ↦ left_bound _ _ _ _
  have hr : ∀ i<N, |r i| ≤ (2:ℤ)^64 := fun _ _ ↦ left_bound _ _ _ _
  have bound : ∀ k<156, |pay k-total N A m r b k| < (2:ℤ)^255 := by
    intro k _
    exact lt_of_le_of_lt (le_trans (abs_sub _ _)
      (add_le_add (allowance_bound _ _ _ hd) (total_bound N A m r b hN hA hm hr k))) (by decide)
  have equal : seriesRec 156 pay - evaluate N m r b p =
      series 156 (fun k ↦ pay k-total N A m r b k) := by
    rw [seriesRec_eq,evaluate_eq N A m r b p hN hA hm hr he]
    simp only [series,sub_mul,Finset.sum_sub_distrib]
  change FittedInt.good 156 (seriesRec 156 pay - evaluate N m r b p) = true at ok
  rw [equal] at ok
  intro k hk test
  have got := series_nonneg _ bound ok k hk
  rw [block_iff]
  change total N A m r b k ≤ cap d
  have paid : pay k = cap d := by simp [pay,allowance,test]
  exact (sub_nonneg.mp got).trans_eq paid

/-- This statement is the arithmetic contract exposed to the covering proof. -/
theorem plan_sound (d : ℕ) (hd : d ≤ 16) (p : ℕ → Triple)
    (hp : ∀ i<3*(133+d), Valid (p i)) (plan : List Job)
    (ok : plan.all (rowCheck d p) = true) :
    ∀ j ∈ plan, ∀ k < 156, j.2.2.2.testBit k = true →
      BlockBound d (fun i ↦ rowAt (p i)) j.1 j.2.1 k j.2.2.1 :=
  fun j hj ↦ row_sound d hd p hp j (List.all_eq_true.mp ok j hj)

end EdenPrice.Lanes
#check EdenPrice.Lanes.plan_sound
#print axioms EdenPrice.Lanes.plan_sound
