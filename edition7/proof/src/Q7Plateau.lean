import Q7ClipWindow

/-! Exteriors far below the active window may be replaced by one dense pivot.
The shift in the unsigned price covers the three possible signed changes. -/
noncomputable section
namespace EdenQuad.Clip
open Paid Gain Cash
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 18000

variable {i j : Row} {a b x : Atm} {l r : Option Row}

def pivot (i : Row) : Row := ⟨i.h-38,0⟩
def pick (a : Atm) := a.elim 0 Prod.snd
def low (i : Row) (a : Atm) : Atm := some (i.h-38,pick a)
def sunken (i : Row) (l : Option Row) (a : Atm) : Prop :=
  (l=none → a=none) ∧
  (∀ t, l=some t → t.h ≤ i.h-38) ∧ (∀ p, a=some p → p.1 ≤ i.h-38)

def below (i : Row) (y : Atm) : Prop := ∀ p, y=some p → p.1 ≤ i.h-29

theorem pivot_down (i : Row) (a : Atm) : sunken i (some (pivot i)) (low i a) := by
  simp [sunken,pivot,low]

theorem sunken_mean {c : ℝ} {f : Atm → ℝ} (q : sunken i l a)
    (le : ∀ y, below i y → f y ≤ c) : pass G l a f ≤ c := by
  rw [← pass_const l a c]
  rcases l with _|t
  · rw [q.1 rfl]
    exact le none (by simp [below])
  change act (G t a) f ≤ act (G t a) (fun _ ↦ c)
  refine act_mono_live _ (growth.positive _ _) ?_
  intro y hy _
  have h := q.2.1 _ rfl
  apply le
  rintro p e
  cases Option.some.inj e
  rcases a with _|w
  · rw [← G_low t _ 0 le_rfl] at hy
    have z := upper_support t _ _ y hy
    omega
  have h0 := q.2.2 w rfl
  have z := upper_support t w.1 w.2 y hy
  omega

theorem sunken_equal {c : ℝ} {f : Atm → ℝ} (q : sunken i l a)
    (eq : ∀ y, below i y → f y = c) : pass G l a f = c := by
  apply le_antisymm (sunken_mean q (fun y hy ↦ (eq y hy).le))
  have e := sunken_mean (f:=fun y ↦ -1 * f y) (c:= -1*c) q
    (fun y hy ↦ le_of_eq (by rw [eq _ hy]))
  rw [pass_times] at e
  linarith only [e]

theorem low_contact (q : sunken i l a) (j : Row) (r : Option Row) (b : Atm) :
    pairValue G join01 edge01 i j l r a b = pass G r b (contact G join01 edge01 i j none) := by
  apply sunken_equal q
  rintro (_|⟨y,t⟩) h
  · rfl
  exact pass_eq r b fun z ↦ contact_first_low i j y t z (h _ rfl)

theorem low_tail (q : sunken i l a) (j : Row) (r : Option Row) (b : Atm) :
    pass G l a (tailFee i j r b) = act (G i none) (toll j r b) := by
  apply sunken_equal q
  rintro (_|⟨y,t⟩) h
  · rfl
  have hy : y ≤ i.h-29 := h _ rfl
  rw [tailFee,G_low i y t (by omega)]

def margin (i : Row) (u : Pt) := decay (u.1-(i.h-38))/1000000

theorem low_near (q : sunken i l a) (u : Pt) (hu : i.h-18 ≤ u.1) :
    |Wallet.outside corr l (some u) a| ≤ margin i u := by
  have p : 0 ≤ margin i u := div_nonneg (dp0 _) (by norm_num)
  rcases l with _|t
  · exact (le_of_eq (abs_zero : |(0:ℝ)| = 0)).trans p
  have ht := q.2.1 t rfl
  rcases a with _|w
  · simpa only [Wallet.outside,corr,adjustment,mul_zero,abs_zero] using p
  have d : decay (u.1-t.h) ≤ decay (u.1-(i.h-38)) := decay_le (by omega)
  rw [Wallet.outside,corr,abs_mul,abs_of_nonneg (height_nonneg _ _)]
  exact (mul_le_mul d (Slope.deduction_limit (w.1-t.h))
    (abs_nonneg _) (dp0 _)).trans (by unfold margin;linarith only [dp0 (u.1-(i.h-38))])

theorem low_side (sep : i.h ≤ j.h+16) (u : ℝ × Pt) (hu : u ∈ G j x)
    (y : Atm) (hy : below i y) :
    |corr i x y + corr j y x| ≤ margin i u.2 := by
  have p : 0 ≤ margin i u.2 := div_nonneg (dp0 _) (by norm_num)
  have nil : adjustment i y = 0 := by
    rcases y with _|v
    · rfl
    have := hy v rfl
    simp [adjustment,deduction,cutAmt,show v.1-i.h ≠ 6 by omega,show ¬ 7 ≤ v.1-i.h by omega]
  simp only [corr,nil,mul_zero,zero_add]
  rcases y with _|v
  · simpa only [height,zero_mul,abs_zero] using p
  have y0 := hy v rfl
  rcases x with _|z
  · simpa only [adjustment,mul_zero,abs_zero] using p
  by_cases e : adjustment j (some z) = 0
  · rw [e,mul_zero,abs_zero]
    exact p
  have hx := Slope.nonzero e
  have lb := min_level j _ _ hu
  have ub := upper_support j z.1 z.2 _ hu
  have d := Slope.close_bound (v.1-j.h) (u.2.1-(i.h-38)) 30 (by omega)
  have t : (1:ℝ)/20000000 ≤ rho^30 / 1000000 := by norm_num [rho]
  rw [abs_mul,abs_of_nonneg (height_nonneg _ _)]
  refine (mul_le_mul_of_nonneg_left ((Slope.deduction_limit (z.1-j.h)).trans t)
    (dp0 (v.1-j.h))).trans ?_
  unfold margin
  linarith only [d]

theorem low_middle (q : sunken i l a) (sep : i.h ≤ j.h+16)
    (u : ℝ × Pt) (hu : u ∈ G j x) :
    |pass G l a (fun y ↦ corr i x y + corr j y x)| ≤ margin i u.2 := by
  rw [abs_le]
  refine ⟨?_,sunken_mean q fun y hy ↦ (abs_le.mp (low_side sep u hu y hy)).2⟩
  have h : pass G l a (fun y ↦ -1 * (corr i x y + corr j y x)) ≤ margin i u.2 := by
    apply sunken_mean q
    intro y hy
    linarith only [(abs_le.mp (low_side sep u hu y hy)).1]
  rw [pass_times] at h
  linarith only [h]

theorem low_strip (q : sunken i l a) (early : Slope.Earlier a (i.h-38) (pick a))
    (sep : i.h ≤ j.h+16) (x : Atm) :
    strip i j (some (pivot i)) (low i a) x ≤ strip i j l a x := by
  let f := fun y ↦ corr i x y + corr j y x
  let new := pass G (some (pivot i)) (low i a) f
  let old := pass G l a f
  change act (G j x) (toll i (some (pivot i)) (low i a)) + new ≤ act (G j x) (toll i l a) + old
  rw [← act_const growth j x new,← act_const growth j x old,← act_add,← act_add]
  apply act_mono_live _ (growth.positive _ _)
  intro u hu _
  have h0 := min_level j _ u hu
  have hm : i.h-18 ≤ u.2.1 := by omega
  have v := Slope.reserve i early u.2 hm
  have m := (abs_le.mp (low_near q u.2 hm)).1
  have n := (abs_le.mp (low_near (pivot_down i a) u.2 hm)).2
  have o : -(margin i u.2) ≤ old := (abs_le.mp (low_middle q sep u hu)).1
  have p : new ≤ margin i u.2 := (abs_le.mp (low_middle (pivot_down i a) sep u hu)).2
  unfold toll
  unfold margin at m n o p
  unfold low at *
  linarith only [m,n,o,p,v,dp0 (u.2.1-(i.h-38))]

theorem low_pair (q : sunken i l a) (ok : PairOK i j l r a b) :
    PairOK i j (some (pivot i)) r (low i a) b := by
  have extinct : ¬ Donor i.h l a := by
    rintro ⟨z,e,o,_⟩
    have := q.2.1 _ e
    unfold Row.owns at o
    omega
  refine ⟨ok.left,ok.right,⟨show (0:ℕ)≤3 by decide,Or.inl (Or.inl rfl)⟩,
    ok.rSide,fun h ↦ Or.inl ((ok.lNeed h).resolve_right extinct),ok.rNeed,
    fun h k e ↦ Or.inr ((ok.common h k e).resolve_left extinct),?_,ok.rRear⟩
  intro eq lo
  obtain ⟨v,ev,h⟩ := ok.lRear eq lo
  have := q.2.1 _ ev
  omega

theorem pivot_move (q : sunken i l a) (early : Slope.Earlier a (i.h-38) (pick a))
    (sep : i.h ≤ j.h+16) (ok : PairOK i j l r a b) :
    Moved i j r b l a (some (pivot i)) (low i a) := by
  have h := low_pair q ok
  have p := pivot_down i a
  refine ⟨h,(low_contact q j r b).trans (low_contact p j r b).symm,?_⟩
  suffices e : bill i j (some (pivot i)) r (low i a) b + 1 ≤ bill i j l r a b + 1 by
    linarith only [e]
  rw [bill_formula h,bill_formula ok,low_tail q,low_tail p]
  exact add_le_add (pass_le _ _ (low_strip q early sep)) le_rfl

end EdenQuad.Clip
#print axioms EdenQuad.Clip.low_strip
#print axioms EdenQuad.Clip.pivot_move
