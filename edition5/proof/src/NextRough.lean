import NextGood
import HourPrice

/-! A sufficient check for signed prices. Only the left-radius term is enlarged. -/

namespace EdenPrice.Lanes.NextRough
open EdenFitted
set_option autoImplicit false
set_option maxHeartbeats 2600000
set_option maxRecDepth 18000

def up (N : ℕ) (A : ℕ → ℕ → ℤ) (r : ℕ → ℤ) (b : CellWord) (k : ℕ) : ℤ :=
  inner (leftProduct N (fun i j ↦ |A i j|) r) (aligned (unsigned b) k)

def penalty (N : ℕ) (A : ℕ → ℕ → ℤ) (r : ℕ → ℤ) (b : CellWord) (k : ℕ) : ℤ :=
  up N A r b k - rowError N A r b k

theorem left_nonneg (a : CellWord) (h i : ℕ) : 0 ≤ leftAt a false h i := by
  unfold leftAt
  split
  · exact le_rfl
  split
  · simp [top]
  · exact Int.natCast_nonneg ((a.rad >>> ((3*(i/3+23-h)+i%3)*64)) % 2^64)

theorem safe_penalty (N : ℕ) (A : ℕ → ℕ → ℤ) (r : ℕ → ℤ) (b : CellWord)
    (hN : N ≤ 512) (hA : ∀ i<N, ∀ j<399, |A i j| ≤ (2:ℤ)^67)
    (hr : ∀ i<N, |r i| ≤ (2:ℤ)^64) (nn : ∀ i<N, 0 ≤ r i) (k : ℕ) :
    0 ≤ penalty N A r b k ∧ penalty N A r b k ≤ (2:ℤ)^228 := by
  have ab : ∀ j<399, |leftProduct N (fun i j ↦ |A i j|) r j| ≤ (2:ℤ)^148 :=
    fun j hj ↦ le_trans (leftProduct_bound N hN (fun i j ↦ |A i j|) r
      (fun i hi u hu ↦ by rw [abs_abs]; exact hA i hi u hu) hr j hj) (by decide)
  have hi : |up N A r b k| ≤ (2:ℤ)^148 * 2^73 :=
    bound_inner _ _ k 148 ab (unsigned_ok b)
  have lo : 0 ≤ rowError N A r b k := by
    refine Finset.sum_nonneg fun i hi ↦ ?_
    exact mul_nonneg (nn i (Finset.mem_range.mp hi)) (abs_nonneg _)
  unfold penalty
  constructor
  · rw [sub_nonneg,up,← contact_left]
    unfold rowError contact
    refine Finset.sum_le_sum fun i hi ↦ ?_
    have tri : |inner (A i) (aligned (signal b true) k)| ≤
        ∑ j ∈ Finset.range 399, |A i j * aligned (signal b true) k j| :=
      Finset.abs_sum_le_sum_abs _ _
    refine le_trans (mul_le_mul_of_nonneg_left tri (nn i (Finset.mem_range.mp hi))) ?_
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun j _ ↦ ?_
    change r i * |A i j * aligned (signal b true) k j| ≤
      r i * |A i j| * |aligned (signal b true) k j|
    rw [abs_mul, mul_assoc]
  · have upperTerm := (abs_le.mp hi).2
    omega

def plusCost (N h : ℕ) (a b : CellWord) (p : ℕ → Triple) : ℤ :=
  let x := compact N h p a true
  let e := compact N h (fun i ↦ rowAbs (p i)) a false
  convolution x (make b true) + convolution (rowAdd (rowAbs x) e) (make b false) +
    convolution e (unsignedRight b)

theorem plusCost_eq (N h : ℕ) (a b : CellWord) (p : ℕ → Triple)
    (hN : N ≤ 512) (h3 : N%3=0) (hp : ∀ i<N, Valid (p i)) :
    plusCost N h a b p = compactValue N h a b p +
      series 156 (penalty N (fun i ↦ rowAt (p i)) (leftAt a false h) b) := by
  let A := fun i ↦ rowAt (p i)
  let r := leftAt a false h
  have hA : ∀ i<N, ∀ j<399, |A i j| ≤ (2:ℤ)^67 := fun i hi ↦ (row_decoded _ (hp i hi)).2
  have hr : ∀ i<N, |r i| ≤ (2:ℤ)^64 := fun _ _ ↦ left_bound _ _ _ _
  have ab : ∀ i<N, rowAbs (p i) = coefficients (fun j ↦ |A i j|) := by
    intro i hi
    have item : p i = coefficients (A i) := (row_decoded _ (hp i hi)).1
    exact (congrArg rowAbs item).trans
      (rowAbs_eq _ (fun j hj ↦ le_trans (hA i hi j hj) (by decide)))
  have bound : ∀ j<399, |leftProduct N (fun i j ↦ |A i j|) r j| ≤ (2:ℤ)^148 :=
    fun j hj ↦ le_trans (leftProduct_bound N hN (fun i j ↦ |A i j|) r
      (fun i hi u hu ↦ by rw [abs_abs]; exact hA i hi u hu) hr j hj) (by decide)
  have high :
      convolution (compact N h (fun i ↦ rowAbs (p i)) a false) (unsignedRight b) =
        series 156 (up N A r b) := by
    change _ = series 156 (fun k ↦ inner (leftProduct N (fun i j ↦ |A i j|) r) (aligned (unsigned b) k))
    rw [compact_eq N h h3, combine_eq N _ r (fun i j ↦ |A i j|) ab,
      unsigned_eq, convolution_eq _ _ bound (unsigned_ok b)]
  have old : window N h (errTerm a h p (make b true)) = series 156 (rowError N A r b) :=
    (window_error N h a b p).trans
      (evalError_eq N A r b p hA (fun i hi ↦ (row_decoded _ (hp i hi)).1))
  have delta : series 156 (penalty N A r b) =
      series 156 (up N A r b) - series 156 (rowError N A r b) := by
    simp only [series, penalty, sub_mul, Finset.sum_sub_distrib]
  unfold plusCost compactValue
  dsimp only
  rw [high, old, delta]
  ring

def one (d : ℕ) (p : ℕ → Triple) (h a b mask : ℕ) : Bool :=
  FittedInt.good 156 (HourPrice.budget d 1 mask -
    plusCost (3*(133+d)) h (nodeWord01 a) (nodeWord01 b) p)

def spreadOne (d : ℕ) (p z : ℕ → Triple) (h a b mask : ℕ) : Bool :=
  let n := 3*(133+d)
  let center := plusCost n h (nodeWord01 a) (nodeWord01 b) p
  let spread := compactDelta n h z (nodeWord01 a)
  let e := convolution spread (unsignedRight (nodeWord01 b)) +
    convolution spread (make (nodeWord01 b) false)
  FittedInt.good 156 (HourPrice.budget d 2 mask - (center+e))

theorem one_imp (d : ℕ) (p : ℕ → Triple) (hd : d ≤ 16)
    (hp : ∀ i<3*(133+d), Valid (p i)) (h a b mask : ℕ)
    (ok : one d p h a b mask = true) : quickJob d p h a b mask = true := by
  let N := 3*(133+d)
  let A := fun i ↦ rowAt (p i)
  let m := leftAt (nodeWord01 a) true h
  let r := leftAt (nodeWord01 a) false h
  let B := nodeWord01 b
  let cost := total N A m r B
  let bal := fun i ↦ allowance d mask i - cost i
  have hN : N ≤ 512 := by unfold N; omega
  have h3 : N%3=0 := by unfold N; omega
  have hA : ∀ i<N, ∀ j<399, |A i j| ≤ (2:ℤ)^67 := fun i hi ↦ (row_decoded _ (hp i hi)).2
  have hm : ∀ i<N, |m i| ≤ (2:ℤ)^64 := fun _ _ ↦ left_bound _ _ _ _
  have hr : ∀ i<N, |r i| ≤ (2:ℤ)^64 := fun _ _ ↦ left_bound _ _ _ _
  have eq : HourPrice.budget d 1 mask - compactValue N h (nodeWord01 a) B p =
      series 156 bal := by
    rw [HourPrice.single_budget, seriesRec_eq, compactValue_eq N h h3,
        evaluate_eq N A m r B p hN hA hm hr (fun i hi ↦ (row_decoded _ (hp i hi)).1)]
    simp only [series, bal, cost, sub_mul, Finset.sum_sub_distrib]
  have bound : ∀ k<156, |bal k| ≤ (2:ℤ)^228 := by
    intro k _
    change |allowance d mask k - total N A m r B k| ≤ (2:ℤ)^228
    exact le_trans (abs_sub _ _) (le_trans (add_le_add (allowance_bound d mask k hd)
      (total_bound N A m r B hN hA hm hr k)) (by decide))
  change FittedInt.good 156 (HourPrice.budget d 1 mask - plusCost N h (nodeWord01 a) B p) = true at ok
  have move (x y z : ℤ) : x - (y+z) = x-y-z := by ring
  rw [plusCost_eq _ _ _ _ _ hN h3 hp, move, eq] at ok
  unfold quickJob
  rw [← HourPrice.single_budget, eq]
  exact NextGood.relax bal (penalty N A r B) bound
    (fun k _ ↦ safe_penalty N A r B hN hA hr (fun _ _ ↦ left_nonneg _ _ _) k) ok
theorem spread_imp (d : ℕ) (p z : ℕ → Triple) (hd : d ≤ 16)
    (hp : ∀ i<3*(133+d), Valid (p i)) (hz : ∀ i<3*(133+d), Valid (z i))
    (h a b mask : ℕ) (ok : spreadOne d p z h a b mask = true) :
    spreadQuickOne d p z h a b mask = true := by
  let N := 3*(133+d)
  let A := fun i ↦ rowAt (p i)
  let E := fun i ↦ rowAt (z i)
  let m := leftAt (nodeWord01 a) true h
  let r := leftAt (nodeWord01 a) false h
  let B := nodeWord01 b
  let L := fun k ↦ 2 * allowance d mask k
  let bal := fun k ↦ L k - (total N A m r B k + extra N E m r B k)
  have hN : N ≤ 512 := by unfold N; omega
  have h3 : N%3=0 := by unfold N; omega
  have hA : ∀ i<N, ∀ j<399, |A i j| ≤ (2:ℤ)^67 := fun i hi ↦ (row_decoded _ (hp i hi)).2
  have hE : ∀ i<N, ∀ j<399, |E i j| ≤ (2:ℤ)^67 := fun i hi ↦ (row_decoded _ (hz i hi)).2
  have hm : ∀ i<N, |m i| ≤ (2:ℤ)^64 := fun _ _ ↦ left_bound _ _ _ _
  have hr : ∀ i<N, |r i| ≤ (2:ℤ)^64 := fun _ _ ↦ left_bound _ _ _ _
  have bound : ∀ k<156, |bal k| ≤ (2:ℤ)^228 := by
    intro k _
    change |L k - (total N A m r B k + extra N E m r B k)| ≤ (2:ℤ)^228
    have b1 : |L k| ≤ (2:ℤ)^225 := by
      unfold L
      rw [abs_mul, abs_of_pos (by decide : (0:ℤ)<2)]
      exact le_trans (mul_le_mul_of_nonneg_left (allowance_bound _ _ _ hd) (by decide)) (by decide)
    have b2 := total_bound N A m r B hN hA hm hr k
    have b3 := extra_bound N E m r B hN hE hm hr k
    exact le_trans (le_trans (abs_sub _ _)
      (add_le_add b1 (le_trans (abs_add_le _ _) (add_le_add b2 b3)))) (by decide)
  let delta := compactDelta N h z (nodeWord01 a)
  let span := convolution delta (unsignedRight B) + convolution delta (make B false)
  have eq : HourPrice.budget d 2 mask - (compactValue N h (nodeWord01 a) B p + span) =
      series 156 bal := by
    have ex : span = evalExtra N m r B z := by
      unfold span delta evalExtra
      dsimp only
      rw [compactDelta_eq _ _ h3]
    rw [ex, HourPrice.double_budget, seriesRec_eq, compactValue_eq N h h3,
        evaluate_eq N A m r B p hN hA hm hr (fun i hi ↦ (row_decoded _ (hp i hi)).1),
        evalExtra_eq N E m r B z hN hE hm hr (fun i hi ↦ (row_decoded _ (hz i hi)).1)]
    simp only [series, bal, L, sub_mul, add_mul, Finset.sum_sub_distrib, Finset.sum_add_distrib]
  have move (x y t w : ℤ) : x - (y+t+w) = x-(y+w)-t := by ring
  change FittedInt.good 156
    (HourPrice.budget d 2 mask - (plusCost N h (nodeWord01 a) B p + span)) = true at ok
  rw [plusCost_eq _ _ _ _ _ hN h3 hp, move, eq] at ok
  change FittedInt.good 156
    (seriesRec 156 L - (compactValue N h (nodeWord01 a) B p + span)) = true
  unfold L
  rw [← HourPrice.double_budget, eq]
  exact NextGood.relax bal (penalty N A r B) bound
    (fun k _ ↦ safe_penalty N A r B hN hA hr (fun _ _ ↦ left_nonneg _ _ _) k) ok

end EdenPrice.Lanes.NextRough
#print axioms EdenPrice.Lanes.NextRough.one_imp
#print axioms EdenPrice.Lanes.NextRough.spread_imp
