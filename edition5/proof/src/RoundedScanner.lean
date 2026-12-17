import SignedGap

/-! Reconstruction of the scanner in real arithmetic with each outward
step rounded in mathematical integers. The horizontal and internal
vertical arithmetic entering W and the finite table scans are hypotheses. -/
noncomputable section
namespace EdenLower

abbrev Word (k : ℕ) := Fin (6+k) → ℕ

abbrev Costs := ∀ k, Word k → ℕ → ℝ

def Good {k : ℕ} (x : Word k) : Prop := (∀ j, x j ≤ cut k) ∧ ∃ j, x j = 0

def digit {k : ℕ} (x : Word k) (j : ℕ) : ℕ :=
  if hj : j < 6+k then x ⟨j,hj⟩ else 0

def back {k : ℕ} (x : Word k) (t : ℕ) : Word k :=
  fun i => if i.val = 0 then t else digit x (6+k-i.val)

def high {k : ℕ} (x : Word k) (m : ℕ) : Word k :=
  fun i => if i.val = 0 then 0 else min (cut k) (digit x (6+k-i.val)+m)

def raised {k : ℕ} (x : Word k) (m : ℕ) : Word k :=
  fun i => if i.val = 5+k then 0 else min (cut k) (x i+m)

def group {k : ℕ} (x : Word k) (m t : ℕ) : Word (k+1) :=
  fun i => min (cut (k+1)) (if i.val = 6+k then t else digit x i.val + m)

def cap (R : Tables) {k : ℕ} (x : Word k) (m t : ℕ) : ℝ :=
  if k < 4 then R (k+1) (group x m t) else 0

def equalCost (W : Costs) {k : ℕ} (x : Word k) (t : ℕ) : ℝ :=
  W k x t + W k (back x t) (digit x 0)

/-- Real-valued upper recurrence initialized by the profile cost.
This surrogate is valid even when the real jump cost loses a term at
saturation. No stationarity of the actual saturated cost is needed. -/
def evolve (W : Costs) (g : Tables) {k : ℕ} (x : Word k) : ℕ → ℝ
  | 0 => W k x 0
  | m+1 => q*evolve W g x m + 2*(g k (raised x (m+1)) - q^(m+1)*g k x)

def discount (g : Tables) {k : ℕ} (x : Word k) : ℕ → ℝ
  | 0 => g k x
  | m+1 => ⌊q*discount g x m⌋

def rounded (W : Costs) (g : Tables) {k : ℕ} (x : Word k) : ℕ → ℝ
  | 0 => W k x 0
  | m+1 => ⌈q*rounded W g x m⌉ + 2*(g k (raised x (m+1)) - discount g x (m+1))

theorem discount_le (g : Tables) {k : ℕ} (x : Word k) (j : ℕ) :
    discount g x j ≤ q^j*g k x := by
  induction j with
  | zero => simp [discount]
  | succ j ih =>
    rw [discount,pow_succ',mul_assoc]
    exact (Int.floor_le _).trans (mul_le_mul_of_nonneg_left ih (by norm_num [q]))

theorem evolve_le (W : Costs) (g : Tables) {k : ℕ} (x : Word k) (j : ℕ) :
    evolve W g x j ≤ rounded W g x j := by
  induction j with
  | zero => exact le_rfl
  | succ j ih =>
    rw [evolve,rounded]
    have a := (mul_le_mul_of_nonneg_left ih (by norm_num [q] : 0 ≤ q)).trans
      (Int.le_ceil _)
    linarith only [a,discount_le g x (j+1)]

def otherCost (W : Costs) {k : ℕ} (x : Word k) (m : ℕ) : ℝ :=
  W k (high x m) (min (cut k) (digit x 0 + m))

def rawCost (W : Costs) (g : Tables) {k : ℕ} (x : Word k) (m : ℕ) : ℝ :=
  evolve W g x m + otherCost W x m

def firstTip (k : ℕ) : Word k := fun i => if i.val=0 then 0 else cut k
def lastTip (k : ℕ) : Word k := fun i => if i.val=5+k then 0 else cut k

/-- Constraints on normalized finite words and explicit gaps only. At
the last level it is enough to check all costs against cap=0. -/
structure Scan (g R : Tables) (W : Costs) : Prop where
  floors : Floors g
  same : ∀ k < 5, ∀ x : Word k, Good x → ∀ t ≤ cut k, Good (back x t) →
    equalCost W x t ≤ cap R x 0 t
  different : ∀ k < 5, ∀ x : Word k, Good x → ∀ m, 0 < m → m ≤ lastGap k →
    rounded W g x m + otherCost W x m ≤ cap R x m 0
  tip : ∀ k < 5, 41 * W k (firstTip k) (cut k) +
    200 * g k (lastTip k) = scaledTail k
  cell : ∀ k < 5, ∀ x : Word k, Good x → threshold k ≤ cap R x (lastGap k) 0

theorem gaps_info (k : ℕ) (hk : k < 5) :
    0 < lastGap k ∧ cut k ≤ lastGap k ∧ cut (k+1) ≤ lastGap k := by
  interval_cases k <;> norm_num [lastGap,cut]

theorem fixed_cell (R : Tables) {k : ℕ} (x : Word k) (m : ℕ)
    (hm : cut (k+1) ≤ m) :
    cap R x m 0 = cap R x (cut (k+1)) 0 := by
  have eq : group x m 0 = group x (cut (k+1)) 0 := by
    funext j
    unfold group
    split
    · rfl
    · omega
  unfold cap
  rw [eq]

theorem fixed_other (W : Costs) {k : ℕ} (x : Word k) (m : ℕ)
    (hm : cut k ≤ m) :
    otherCost W x m = W k (firstTip k) (cut k) := by
  have hh : high x m = firstTip k := by
    funext j
    unfold high firstTip
    split
    · rfl
    · omega
  unfold otherCost
  rw [hh,min_eq_left (by omega : cut k ≤ digit x 0 + m)]

theorem fixed_raised {k : ℕ} (x : Word k) (m : ℕ)
    (hm : cut k ≤ m) : raised x m = lastTip k := by
  funext j
  unfold raised lastTip
  split
  · rfl
  · omega

theorem scan_unbounded (g R : Tables) (W : Costs) (scan : Scan g R W)
    (k : ℕ) (hk : k < 5) (x : Word k) (hx : Good x) (m : ℕ) (hm : 0 < m) :
    rawCost W g x m ≤ cap R x m 0 := by
  obtain ⟨positive,hcut,hcoarse⟩ := gaps_info k hk
  let value := fun j : ℕ => rawCost W g x (j+1)
  let bound := fun j : ℕ => cap R x (j+1) 0
  have full : ∀ j, value j ≤ bound j := by
    apply all_gaps k hk (fun j => j+1) value bound
    · intro j hj
      exact (add_le_add_left (evolve_le W g x (j+1)) _).trans
        (scan.different k hk x hx (j+1) (by omega) hj)
    · intro j hj
      unfold bound
      rw [fixed_cell R x (j+1) (by omega),← fixed_cell R x (lastGap k) hcoarse]
      exact scan.cell k hk x hx
    · rintro (_|j) hj
      · omega
      refine ⟨j,rfl,?_,?_⟩
      · unfold bound
        rw [fixed_cell R x (j+1) (by omega),fixed_cell R x (j+1+1) (by omega)]
      · unfold value rawCost
        rw [evolve,fixed_other W x (j+1) (by omega),fixed_other W x (j+1+1) (by omega),
          fixed_raised x (j+1+1) (by omega)]
        have nonneg : 0 ≤ q^(j+1+1) := pow_nonneg (by norm_num [q]) _
        have low := mul_le_mul_of_nonneg_left (scan.floors k hk x hx.1 hx.2) nonneg
        have tip := scan.tip k hk
        unfold q at *
        linarith only [low,tip]
  cases m with
  | zero => omega
  | succ j => exact full j

end EdenLower
end
