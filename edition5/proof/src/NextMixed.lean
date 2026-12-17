import NextRough

/-! A hybrid test. Rows selected by the witness retain the exact right convolution.
All other rows are charged by the triangle inequality. Any witness is sound. -/
namespace EdenPrice.Lanes.NextMixed
open EdenFitted
open NextRough (penalty up safe_penalty left_nonneg)
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 20000

def loose (bits : ℕ) (a : CellWord) (h i : ℕ) : ℤ :=
  if bits.testBit i then 0 else leftAt a false h i

theorem loose_nonneg (bits : ℕ) (a : CellWord) (h i : ℕ) : 0 ≤ loose bits a h i := by
  unfold loose
  split
  · exact le_rfl
  · exact left_nonneg _ _ _

theorem loose_bound (bits : ℕ) (a : CellWord) (h i : ℕ) :
    |loose bits a h i| ≤ (2:ℤ)^64 := by
  unfold loose
  split
  · decide
  · exact left_bound _ _ _ _

def rest (N h : ℕ) (a : CellWord) (bits : ℕ) (p : ℕ → Triple) : Triple :=
  let f (c : ℕ) := window N h (weighted p (loose bits a h) c)
  ⟨f 0, f 1, f 2⟩

theorem short_sum (N h : ℕ) (a : CellWord) (f : ℕ → ℤ)
    (hz : ∀ i, leftAt a false h i = 0 → f i = 0) : window N h f = subtotal N f := by
  have lo : ∀ i<lower N h, f i = 0 := by
    intro i hi
    apply hz
    unfold lower at hi
    rw [leftAt,if_pos (by omega)]
  have above : subtotal (N-upper N h) (fun i ↦ f (upper N h+i)) = 0 := by
    rw [subtotal_eq]
    refine Finset.sum_eq_zero fun i hi ↦ ?_
    have hn := Finset.mem_range.mp hi
    apply hz
    unfold upper at hn ⊢
    rw [leftAt,if_neg (by omega),if_pos (by omega)]
    rfl
  rw [subtotal_window N h f lo, above, add_zero]

theorem rest_eq (N h : ℕ) (a : CellWord) (bits : ℕ) (p : ℕ → Triple) :
    rest N h a bits p = combine N p (loose bits a h) := by
  have step (c : ℕ) : window N h (weighted p (loose bits a h) c) =
      subtotal N (weighted p (loose bits a h) c) := by
    refine short_sum N h a _ fun i z ↦ ?_
    have hz : loose bits a h i = 0 := by simp [loose,z]
    rw [weighted,hz]
    rfl
  unfold rest
  dsimp only
  rw [step,step,step]
  rfl

def tight (N h : ℕ) (a b : CellWord) (p : ℕ → Triple) (bits : ℕ) : ℤ :=
  HourPrice.descend (lower N h)
    (fun i ↦ if bits.testBit i then errTerm a h p (make b true) i else 0)
    (upper N h)

theorem tight_eq (N h : ℕ) (a b : CellWord) (p : ℕ → Triple) (bits : ℕ) :
    tight N h a b p bits + evalError N (loose bits a h) b p =
      window N h (errTerm a h p (make b true)) := by
  let g := fun i ↦ if bits.testBit i then errTerm a h p (make b true) i else 0
  have hs : tight N h a b p bits = subtotal N g := by
    have edge : ∀ i, leftAt a false h i = 0 → g i = 0 := by
      intro i hi
      simp [g,errTerm,hi]
    exact (HourPrice.descend_eq (lower N h) (upper N h) g).trans (short_sum N h a g edge)
  rw [hs,window_error]
  unfold evalError
  dsimp only
  rw [subtotal_eq, subtotal_eq, subtotal_eq, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  cases hi : bits.testBit i <;> simp [g,errTerm,loose,hi]

def plusCost (bits N h : ℕ) (a b : CellWord) (p : ℕ → Triple) : ℤ :=
  let x := compact N h p a true
  let e := compact N h (fun i ↦ rowAbs (p i)) a false
  let residual := rest N h a bits (fun i ↦ rowAbs (p i))
  convolution x (make b true) + convolution (rowAdd (rowAbs x) e) (make b false) +
    (tight N h a b p bits + convolution residual (unsignedRight b))

theorem plusCost_eq (bits N h : ℕ) (a b : CellWord) (p : ℕ → Triple)
    (hN : N ≤ 512) (hp : ∀ i<N, Valid (p i)) :
    plusCost bits N h a b p = compactValue N h a b p +
      series 156 (penalty N (fun i ↦ rowAt (p i)) (loose bits a h) b) := by
  let A := fun i ↦ rowAt (p i)
  let r := loose bits a h
  have hA : ∀ i<N, ∀ j<399, |A i j| ≤ (2:ℤ)^67 := fun i hi ↦ (row_decoded _ (hp i hi)).2
  have hr : ∀ i<N, |r i| ≤ (2:ℤ)^64 := fun _ _ ↦ loose_bound _ _ _ _
  have ab : ∀ i<N, rowAbs (p i) = coefficients (fun j ↦ |A i j|) := by
    intro i hi
    have item : p i = coefficients (A i) := (row_decoded _ (hp i hi)).1
    exact (congrArg rowAbs item).trans
      (rowAbs_eq _ (fun j hj ↦ le_trans (hA i hi j hj) (by decide)))
  have bound : ∀ j<399, |leftProduct N (fun i j ↦ |A i j|) r j| ≤ (2:ℤ)^148 :=
    fun j hj ↦ le_trans (leftProduct_bound N hN (fun i j ↦ |A i j|) r
      (fun i hi u hu ↦ by rw [abs_abs]; exact hA i hi u hu) hr j hj) (by decide)
  have high :
      convolution (rest N h a bits (fun i ↦ rowAbs (p i))) (unsignedRight b) =
        series 156 (up N A r b) := by
    change _ = series 156 (fun k ↦ inner (leftProduct N (fun i j ↦ |A i j|) r) (aligned (unsigned b) k))
    rw [rest_eq, combine_eq N _ r (fun i j ↦ |A i j|) ab,
      unsigned_eq, convolution_eq _ _ bound (unsigned_ok b)]
  have old : evalError N r b p = series 156 (rowError N A r b) :=
    evalError_eq N A r b p hA (fun i hi ↦ (row_decoded _ (hp i hi)).1)
  have delta : series 156 (penalty N A r b) =
      series 156 (up N A r b) - series 156 (rowError N A r b) := by
    simp only [series, penalty, sub_mul, Finset.sum_sub_distrib]
  unfold plusCost compactValue
  dsimp only
  rw [high, ← tight_eq N h a b p bits, old, delta]
  ring

def one (bits d : ℕ) (p : ℕ → Triple) (h a b mask : ℕ) : Bool :=
  FittedInt.good 156 (HourPrice.budget d 1 mask -
    plusCost bits (3*(133+d)) h (nodeWord01 a) (nodeWord01 b) p)

def spreadOne (bits d : ℕ) (p z : ℕ → Triple) (h a b mask : ℕ) : Bool :=
  let n := 3*(133+d)
  let center := plusCost bits n h (nodeWord01 a) (nodeWord01 b) p
  let spread := compactDelta n h z (nodeWord01 a)
  let e := convolution spread (unsignedRight (nodeWord01 b)) +
    convolution spread (make (nodeWord01 b) false)
  FittedInt.good 156 (HourPrice.budget d 2 mask - (center+e))

theorem one_imp (bits d : ℕ) (p : ℕ → Triple) (hd : d ≤ 16)
    (hp : ∀ i<3*(133+d), Valid (p i)) (h a b mask : ℕ)
    (ok : one bits d p h a b mask = true) : quickJob d p h a b mask = true := by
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
  change FittedInt.good 156 (HourPrice.budget d 1 mask - plusCost bits N h (nodeWord01 a) B p) = true at ok
  have move (x y z : ℤ) : x - (y+z) = x-y-z := by ring
  rw [plusCost_eq bits _ _ _ _ _ hN hp, move, eq] at ok
  unfold quickJob
  rw [← HourPrice.single_budget, eq]
  exact NextGood.relax bal (penalty N A (loose bits (nodeWord01 a) h) B) bound
    (fun k _ ↦ safe_penalty N A (loose bits (nodeWord01 a) h) B hN hA
      (fun _ _ ↦ loose_bound _ _ _ _) (fun _ _ ↦ loose_nonneg _ _ _ _) k) ok
theorem spread_imp (bits d : ℕ) (p z : ℕ → Triple) (hd : d ≤ 16)
    (hp : ∀ i<3*(133+d), Valid (p i)) (hz : ∀ i<3*(133+d), Valid (z i))
    (h a b mask : ℕ) (ok : spreadOne bits d p z h a b mask = true) :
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
    (HourPrice.budget d 2 mask - (plusCost bits N h (nodeWord01 a) B p + span)) = true at ok
  rw [plusCost_eq bits _ _ _ _ _ hN hp, move, eq] at ok
  change FittedInt.good 156
    (seriesRec 156 L - (compactValue N h (nodeWord01 a) B p + span)) = true
  unfold L
  rw [← HourPrice.double_budget, eq]
  exact NextGood.relax bal (penalty N A (loose bits (nodeWord01 a) h) B) bound
    (fun k _ ↦ safe_penalty N A (loose bits (nodeWord01 a) h) B hN hA
      (fun _ _ ↦ loose_bound _ _ _ _) (fun _ _ ↦ loose_nonneg _ _ _ _) k) ok

end EdenPrice.Lanes.NextMixed
#print axioms EdenPrice.Lanes.NextMixed.one_imp
#print axioms EdenPrice.Lanes.NextMixed.spread_imp
