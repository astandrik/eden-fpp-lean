import TrCashCheck

/-! Extend two finite tables in both directions by geometric scaling.
Only symmetry and the verified inequalities of the tables are used. -/
noncomputable section
namespace EdenTri.Cash
open Paid
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 12000

def rho : ℝ := 197/200
def beta : ℝ := 1/250000000000

theorem small : 0 < rho ∧ rho < 1 := by norm_num [rho]
theorem bp : 0 ≤ beta := by norm_num [beta]
theorem dp : (0:ℝ) < denom := by exact_mod_cast denom_pos
theorem beta_eq : beta * denom = (betaNumer:ℝ) := by
  have h : (betaNumer:ℝ)*250000000000 = (denom:ℝ) := by exact_mod_cast beta_data.2
  unfold beta
  rw [← h]
  ring

def tab (k : Bool) (s t : Fin 4) (x : ℤ) : ℝ := (code k s t x:ℝ) / denom

def price (k : Bool) (s t : Fin 4) (x : ℤ) : ℝ :=
  if x < -72 then tab k s t (-72) * rho ^ (-72-x).toNat
  else if 72 < x then 1 - tab k t s (-72) * rho ^ (x-72).toNat
  else tab k s t x

def lookup (k : Bool) : Two
  | none, none => 1/2
  | none, some _ => 1
  | some _, none => 0
  | some p, some q => price k p.2 q.2 (q.1-p.1)

theorem fields (k : Bool) (s t : Fin 4) (x : ℤ) (l : -72 ≤ x) (h : x ≤ 72) :
    0 ≤ code k s t x ∧ code k s t x ≤ denom ∧
      code k s t x + code k t s (-x) = denom ∧
      (x < 72 → code k s t x ≤ code k s t (x+1)) ∧
      (stop k ≤ x → x < 72 →
        (denom - code k s t (x+1))*200 = (denom - code k s t x)*197) := by
  let i : Fin 145 := ⟨(x+72).toNat,by omega⟩
  have h0 : (i.val : ℤ)-72 = x := by dsimp [i]; omega
  have z := safe k s t i
  dsimp only at z
  rw [h0] at z
  exact z

theorem inside (k : Bool) (s t : Fin 4) (x : ℤ) (l : -72 ≤ x) (h : x ≤ 72) :
    price k s t x = tab k s t x := by
  rw [price,if_neg (by omega),if_neg (by omega)]

theorem tab_unit (k : Bool) (s t : Fin 4) (x : ℤ) (l : -72 ≤ x) (h : x ≤ 72) :
    0 ≤ tab k s t x ∧ tab k s t x ≤ 1 := by
  have a := fields k s t x l h
  have b : (0:ℝ) ≤ code k s t x := by exact_mod_cast a.1
  have c : (code k s t x:ℝ) ≤ denom := by exact_mod_cast a.2.1
  exact ⟨div_nonneg b dp.le, (div_le_one dp).2 c⟩

theorem tab_flip (k : Bool) (s t : Fin 4) (x : ℤ) (l : -72 ≤ x) (h : x ≤ 72) :
    tab k s t x + tab k t s (-x) = 1 := by
  rw [tab,tab,← add_div,← Int.cast_add,(fields k s t x l h).2.2.1,div_self dp.ne']

theorem complement (k : Bool) (s t : Fin 4) (x : ℤ) :
    price k s t x + price k t s (-x) = 1 := by
  rcases lt_or_ge x (-72) with h|h
  · rw [price,if_pos h,price,if_neg (by omega),if_pos (by omega),
      show -x-72 = -72-x by omega]
    ring
  rcases lt_or_ge 72 x with l|l
  · rw [price,if_neg (by omega),if_pos l,price,if_pos (by omega),
      show -72- -x = x-72 by omega]
    ring
  rw [inside _ _ _ _ h l,inside _ _ _ _ (by omega) (by omega)]
  exact tab_flip k s t x h l

theorem tail_unit (k : Bool) (s t : Fin 4) (n : ℕ) :
    0 ≤ tab k s t (-72)*rho^n ∧ tab k s t (-72)*rho^n ≤ 1 := by
  have h := tab_unit k s t (-72) le_rfl (by norm_num)
  exact ⟨mul_nonneg h.1 (pow_nonneg small.1.le _),
    (mul_le_mul h.2 (pow_le_one₀ small.1.le small.2.le) (pow_nonneg small.1.le _) zero_le_one).trans_eq (one_mul _)⟩

theorem unit (k : Bool) (s t : Fin 4) (x : ℤ) :
    0 ≤ price k s t x ∧ price k s t x ≤ 1 := by
  rw [price]
  split
  · exact tail_unit _ _ _ _
  split
  · have h := tail_unit k t s (x-72).toNat
    exact ⟨sub_nonneg.mpr h.2, sub_le_self _ h.1⟩
  exact tab_unit k s t x (by omega) (by omega)

theorem profit (k : Bool) : Profit (lookup k) where
  bounds := by
    rintro (_|⟨x,s⟩) (_|⟨y,t⟩)
    · norm_num [lookup]
    · norm_num [lookup]
    · norm_num [lookup]
    · exact unit k s t (y-x)
  symm := by
    rintro (_|⟨x,s⟩) (_|⟨y,t⟩)
    · norm_num [lookup]
    · norm_num [lookup]
    · norm_num [lookup]
    · change price k s t (y-x)+price k t s (x-y) = 1
      simpa only [neg_sub] using complement k s t (y-x)

theorem right_step (k : Bool) (s t : Fin 4) (x : ℤ) (h : stop k ≤ x) :
    1 - price k s t (x+1) = (1 - price k s t x) * rho := by
  have h0 : 0 ≤ x := by unfold stop at h; split at h <;> omega
  by_cases l : x < 72
  · have r := (fields k s t x (by omega) (by omega)).2.2.2.2 h l
    have e : (((denom:ℝ) - code k s t (x+1))*200 =
        ((denom:ℝ) - code k s t x)*197) := by exact_mod_cast r
    rw [inside _ _ _ _ (by omega) (by omega), inside _ _ _ _ (by omega) (by omega)]
    unfold tab rho
    apply mul_right_cancel₀ dp.ne'
    rw [sub_mul,mul_right_comm,sub_mul,div_mul_cancel₀ _ dp.ne',div_mul_cancel₀ _ dp.ne']
    linarith only [e]
  have a (y : ℤ) (hy : 72 ≤ y) :
      1 - price k s t y = tab k t s (-72) * rho ^ (y-72).toNat := by
    rcases eq_or_lt_of_le hy with z|z
    · subst y
      have g := tab_flip k s t 72 (by omega) le_rfl
      rw [inside _ _ _ _ (by omega) le_rfl,
        show ((72:ℤ)-72).toNat = 0 by decide,pow_zero,mul_one]
      linarith only [g]
    rw [price,if_neg (by omega),if_pos z]
    ring
  rw [a _ (by omega),a _ (by omega),
    show (x+1-72).toNat = (x-72).toNat+1 by omega,pow_succ,mul_assoc]

theorem left_step (k : Bool) (s t : Fin 4) (x : ℤ) (h : x ≤ -stop k) :
    price k s t (x-1) = price k s t x * rho := by
  have a := right_step k t s (-x) (by omega)
  have b := complement k s t (x-1)
  rw [show -(x-1) = -x+1 by omega] at b
  have q := congrArg (fun z : ℝ ↦ z * rho) (complement k s t x)
  linarith only [a,b,q]

theorem mono_step (k : Bool) (s t : Fin 4) (x : ℤ) :
    price k s t x ≤ price k s t (x+1) := by
  have h : stop k ≤ 36 := by unfold stop; split <;> omega
  by_cases a : x < -72
  · have j := left_step k s t (x+1) (by omega)
    rw [show x+1-1=x by omega] at j
    exact j.le.trans (mul_le_of_le_one_right (unit _ _ _ _).1 small.2.le)
  by_cases b : x < 72
  · rw [inside _ _ _ _ (by omega) (by omega), inside _ _ _ _ (by omega) (by omega)]
    exact div_le_div_of_nonneg_right (by exact_mod_cast
      (fields k s t x (by omega) (by omega)).2.2.2.1 b) dp.le
  have j := (right_step k s t x (by omega)).le.trans
    (mul_le_of_le_one_right (sub_nonneg.mpr (unit k s t x).2) small.2.le)
  linarith only [j]

theorem mono (k : Bool) (s t : Fin 4) : Monotone (price k s t) := by
  intro x y h
  have bound (n : ℕ) : price k s t x ≤ price k s t (x+n) := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Nat.cast_succ,← add_assoc]
      exact ih.trans (mono_step _ _ _ _)
  simpa only [show x+((y-x).toNat:ℤ) = y by omega] using bound (y-x).toNat

theorem before (k : Bool) (x y : ℤ) (t : Fin 4) (b : Atm) (h : x ≤ y) :
    lookup k (some (y,t)) b ≤ lookup k (some (x,t)) b := by
  rcases b with _|⟨z,u⟩
  · exact le_rfl
  exact mono k t u (show z-y ≤ z-x by omega)

theorem blank (k : Bool) (a b : Atm) (h : b ≠ none) :
    lookup k a b ≤ lookup k none b := by
  cases b
  · contradiction
  · exact ((profit k).bounds _ _).2

end EdenTri.Cash
#print axioms EdenTri.Cash.profit
#print axioms EdenTri.Cash.right_step
#print axioms EdenTri.Cash.left_step
#print axioms EdenTri.Cash.before
#print axioms EdenTri.Cash.blank
