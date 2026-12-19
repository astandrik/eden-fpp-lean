import TriLazyTime

/-! The marked-wall input is used through the finite tail identity only.
The auxiliary heat kernel runs on integer coordinates and needs no coupling. -/
noncomputable section
namespace EdenTri.LazyHeat
open Finset
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 18000

def signal (n : ℕ) (y : ℝ) :=
  shape (elapsed n) (7*⌊Real.sqrt y⌋) + 53*harmonic n

theorem evaluate (n : ℕ) (x : Pt) :
    Sextic.level (signal n) (some x) =
      shape (elapsed n) (7*max (x.1-9) 0) + 53*harmonic n := by
  rw [Sextic.level,quad,ht,signal,Real.sqrt_sq (le_max_right _ _)]
  have e : max ((x.1:ℝ)-9) 0 = ((max (x.1-9) 0:ℤ):ℝ) := by norm_cast
  rw [e,Int.floor_intCast]

theorem even_abs (m : ℕ) (x : ℤ) : shape m |x| = shape m x := by
  rcases le_total x 0 with h|h
  · rw [abs_of_nonpos h,shape_even]
  · rw [abs_of_nonneg h]

theorem clipped (n k : ℕ) (z : ℤ) (x : Pt) :
    Sextic.tray (signal n) k z (some x) ≤
      shape (elapsed n) (7*max (x.1-9) 0 + 7*z) + 53*harmonic n := by
  rw [Sextic.tray,clip_lead,signal,Real.sqrt_sq (by positivity),Int.floor_natCast]
  refine add_le_add (le_trans ?_ (even_abs _ _).le) le_rfl
  refine mono _ (by positivity) ?_
  rw [abs_eq_max_neg]
  omega

variable {G : Rule} {p : ℤ → ℝ}

theorem on_wall (g : Growth G) (h : StencilLaw p) (d : FlatSteps G p)
    (fit : 49*variance p ≤ 86) (n : ℕ) (a : Atm) :
    act (G ground a) (fun b ↦ act (G ground b) (Sextic.level (signal n))) ≤
      act (G ground a) (Sextic.level (signal (n+1))) := by
  obtain ⟨k,e⟩ := Sextic.transport g h d a (signal n)
  rw [e]
  apply act_mono _ (g.positive _ _)
  intro x
  refine (sum_le_sum (s:=stencil) (fun z hz ↦
    mul_le_mul_of_nonneg_left (clipped n k z x) (h.positive z hz))).trans ?_
  simp_rw [mul_add]
  rw [sum_add_distrib,← sum_mul,h.unit,one_mul,evaluate,harmonic,harmonic,sum_range_succ]
  linarith only [transfer h fit n (7*max (x.1-9) 0)]

theorem expected (g : Growth G) (h : StencilLaw p) (d : FlatSteps G p)
    (fit : 49*variance p ≤ 86) (n q : ℕ) :
    ev G (List.replicate (n+1) ground) (Sextic.level (signal q)) ≤ signal (q+n) 0 := by
  induction n generalizing q with
  | zero =>
    rw [List.replicate_succ,List.replicate_zero,ev,ev,Sextic.start g d,Nat.add_zero]
  | succ n ih =>
    rw [List.replicate_succ,List.replicate_succ,ev,ev]
    refine (ev_mono g _ (on_wall g h d fit q)).trans ?_
    have prev := ih (q+1)
    rw [List.replicate_succ,ev] at prev
    rw [show q+n.succ=q+1+n by omega]
    exact prev

theorem dominates (m : ℕ) (x : ℤ) : |(x:ℝ)| ≤ shape m x := by
  induction m with
  | zero => exact (shape_zero _).symm.le
  | succ m ih => rw [evolve]; exact le_add_of_le_of_nonneg ih (div_nonneg (pulse_pos _ _) (by norm_num))

theorem point (a : Atm) : 7*ht a ≤ Sextic.level (signal 0) a + 63 := by
  cases a with
  | none =>
    have h := dominates (elapsed 0) 0
    simp [Sextic.level,signal,ht,quad,harmonic] at h ⊢
    linarith only [h]
  | some x =>
    rw [evaluate,ht,harmonic,sum_range_zero,mul_zero,add_zero]
    have e := (le_abs_self _).trans (dominates (elapsed 0) (7*max (x.1-9) 0))
    push_cast at e
    linarith only [e,le_max_left ((x.1:ℝ)-9) 0]

theorem initial {B : ℝ} (g : Growth G) (h : StencilLaw p) (d : Flat G p)
    (fit : 49*variance p ≤ 86) (n : ℕ) (lo : 1024 ≤ elapsed n) (hi : n ≤ 2^35)
    (pos : 1908≤7*(B-11))
    (cap : (318336:ℝ)/1000000*(elapsed n:ℝ) ≤ (7*(B-11)-1908)^2) :
    price G (List.replicate (n+1) ground) ≤ B := by
  have test := ev_mono g (List.replicate (n+1) ground) point
  rw [ev_mul,ev_add,ev_const g] at test
  have val := expected g h d.steps fit n 0
  rw [zero_add,signal,Real.sqrt_zero,Int.floor_zero,mul_zero] at val
  have total : harmonic n ≤ 36 := by
    refine (harmonic_mono hi).trans ?_
    exact (harmonic_bound 35).trans (by norm_num)
  have height : shape (elapsed n) 0 ≤ 7*(B-11)-1908 :=
    le_of_sq_le_sq ((start_cap _ lo).trans cap) (sub_nonneg.mpr pos)
  unfold price
  linarith only [test,val,total,height]

end EdenTri.LazyHeat
#print axioms EdenTri.LazyHeat.on_wall
#print axioms EdenTri.LazyHeat.initial
