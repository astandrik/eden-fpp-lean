import Q7GapPrices
import Q7ClipWindow

/-! Only one of the original six payments is needed to absorb the two
orientation errors. The other five remain nonnegative. -/
noncomputable section
namespace EdenQuad.Gap
open Paid Cash Gain Clip
set_option autoImplicit false
set_option maxHeartbeats 6500000
set_option maxRecDepth 23000

variable {i j : Row} {a b : Atm} {l r : Option Row}

def base (i j : Row) (l : Option Row) (a b : Atm) :=
  pass G l a (fun y ↦ ap i y (charge j b))

theorem pass_positive {f : Atm → ℝ} (h : ∀ x, 0 ≤ f x) (r : Option Row) (b : Atm) :
    0 ≤ pass G r b f := by
  rw [← pass_const r b 0]
  exact pass_le _ _ h

theorem base_le (i j : Row) (l r : Option Row) (a b : Atm) :
    base i j l a b ≤ Clip.bill i j l r a b := by
  have one : 0 ≤ Wallet.side G charge i j l r a b := by
    unfold Wallet.side
    apply pass_positive
    intro x
    refine add_nonneg ?_ (pass_positive (fun y ↦ charge_nonneg i x y) _ _)
    apply ap_nonneg
    intro u
    refine add_nonneg (charge_nonneg _ _ _) ?_
    cases l
    · exact le_rfl
    · exact charge_nonneg _ _ _
  refine le_trans ?_ (le_add_of_nonneg_left one)
  change base i j l a b ≤ Wallet.side G charge j i r l b a
  unfold base Wallet.side
  apply pass_le
  intro y
  refine le_trans ?_ (le_add_of_nonneg_right (pass_positive (charge_nonneg j y) _ _))
  apply Gain.compare
  intro v
  have e : 0 ≤ Wallet.outside charge r v b := by
    cases r
    · exact le_rfl
    · exact charge_nonneg _ _ _
  exact le_add_of_nonneg_right e

def Near (b x : Atm) : Prop :=
  x=none ∨ ∃ (p q : Pt), b=some p ∧ x=some q ∧ |q.1-p.1| ≤ 21

theorem regular_pass (reg : Regular r b) {f g : Atm → ℝ}
    (h : ∀ x, Near b x → f x ≤ g x) :
    pass G r b f ≤ pass G r b g := by
  rcases r with _|s
  · exact h b (Or.inl reg)
  obtain ⟨p,rfl,w⟩ := reg
  change act (G s (some p)) f ≤ act (G s (some p)) g
  apply act_mono_live _ (growth.positive _ _)
  intro q hq _
  apply h
  refine Or.inr ⟨p,q.2,rfl,rfl,?_⟩
  have lo := min_level s _ _ hq
  have hi := upper_support s p.1 p.2 q hq
  unfold Window at w
  rw [abs_le]
  omega

theorem front_gain (hi : i.h ≤ -16) (hj : j.h=0) {x : Atm} (q : Near b x) (y : Atm) :
    corr dense x y ≤ corr i x y + (1/20000:ℝ)*ap i y (charge j b) := by
  rcases q with rfl|⟨p,z,rfl,rfl,h⟩
  · simp only [corr,height,zero_mul,zero_add]
    exact mul_nonneg (by norm_num) (ap_nonneg _ _ _ (charge_nonneg _ _))
  exact gain_change hi hj p z h y

theorem high_zero (hi : i.h ≤ -16) (hj : j.h=0) (x : Atm)
    (u : ℝ × Pt) (hu : u ∈ G j x) : corr i a (some u.2) = 0 := by
  have lo := min_level j x u hu
  have zero : adjustment i (some u.2) = 0 := by
    by_contra n
    have := Slope.nonzero n
    omega
  rw [corr,zero,mul_zero]

theorem front (hi : i.h ≤ -16) (hj : j.h=0) (reg : Regular r b) (l : Option Row) (a : Atm) :
    Wallet.side G corr dense j l r a b ≤ Wallet.side G corr i j l r a b +
      (1/20000:ℝ)*base i j l a b := by
  unfold Wallet.side
  rw [← pass_const r b ((1/20000:ℝ)*base i j l a b),← pass_add]
  apply regular_pass reg
  intro x hx
  rw [add_assoc]
  refine add_le_add ?_ ?_
  · apply le_of_eq
    apply act_congr
    intro u hu
    rw [high_zero (show dense.h ≤ -16 from le_rfl) hj _ _ hu,high_zero hi hj _ _ hu]
  · unfold base
    rw [← pass_times,← pass_add]
    exact pass_le l a (front_gain hi hj hx)

def capped (j : Row) (r : Option Row) (b : Atm) : Atm → ℝ
  | none => 0
  | some p => if p.1 ≤ -12 then height j b / 4000000
    else corr j b (some p) + Wallet.outside corr r (some p) b

theorem far_zero (hj : j.h=0) (b : Atm) (p : Pt) (hp : p.1 ≤ -12) :
    corr j b (some p) = 0 := by
  rw [corr,zero_low j p (by omega),mul_zero]

theorem capped_low (j : Row) (r : Option Row) (b : Atm) (p : Pt) (hp : p.1 ≤ -12) :
    capped j r b (some p) = height j b / 4000000 := by
  simp [capped,hp]

theorem capped_high (j : Row) (r : Option Row) (b : Atm) (p : Pt) (hp : ¬ p.1 ≤ -12) :
    capped j r b (some p) = corr j b (some p) + Wallet.outside corr r (some p) b := by
  simp [capped,hp]

theorem upper_side (hi : i.h ≤ -16) (hj : j.h=0)
    (r : Option Row) (b y : Atm) :
    act (G dense y) (fun v ↦ corr j b v + Wallet.outside corr r v b) ≤
      act (G i y) (fun v ↦ corr j b v + Wallet.outside corr r v b) +
        (1/20000:ℝ)*ap i y (charge j b) := by
  refine le_trans (b:=act (G dense y) (capped j r b)) ?_ ?_
  · apply act_mono_live _ (growth.positive _ _)
    intro v hv _
    by_cases low : v.2.1 ≤ -12
    · rw [capped_low _ _ _ _ low,far_zero hj _ _ low,zero_add]
      exact outside_new hj r b v.2 (min_level dense y v hv) low
    · rw [capped_high _ _ _ _ low]
  rw [low_action dense i le_rfl hi y _ _ (capped_low j r b)]
  unfold ap
  rw [← act_mul,← act_add]
  apply act_mono _ (growth.positive _ _)
  intro p
  by_cases low : p.1 ≤ -12
  · rw [capped_low _ _ _ _ low,far_zero hj _ _ low,zero_add]
    exact outside_change hj r b p low
  rw [capped_high _ _ _ _ low]
  exact le_add_of_nonneg_right (mul_nonneg (by norm_num) (charge_nonneg _ _ _))

theorem rear (hi : i.h ≤ -16) (hj : j.h=0) (l r : Option Row) (a b : Atm) :
    Wallet.side G corr j dense r l b a ≤ Wallet.side G corr j i r l b a +
      (1/20000:ℝ)*base i j l a b := by
  unfold Wallet.side base
  rw [← pass_times,← pass_add]
  apply pass_le
  intro y
  rw [add_right_comm]
  exact add_le_add (upper_side hi hj r b y) le_rfl

theorem bill_le (hi : i.h ≤ -16) (hj : j.h=0) (reg : Regular r b)
    (ok : PairOK i j l r a b) (ok' : PairOK dense j l r a b) :
    Clip.bill dense j l r a b ≤ (1+1/10000:ℝ) * Clip.bill i j l r a b := by
  have cost : Clip.bill dense j l r a b ≤ Clip.bill i j l r a b +
      (1/10000:ℝ) * base i j l a b := by
    rw [split_bill ok',split_bill ok,allowance_stable W (i:=dense) le_rfl hi hj]
    unfold Wallet.six
    linarith only [front hi hj reg l a,rear hi hj l r a b]
  linarith only [cost,base_le i j l r a b]

end EdenQuad.Gap
#print axioms EdenQuad.Gap.base_le
#print axioms EdenQuad.Gap.front
#print axioms EdenQuad.Gap.rear
#print axioms EdenQuad.Gap.bill_le
