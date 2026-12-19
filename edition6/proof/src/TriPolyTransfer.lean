import TriMoment

/-! Extend the exact flat-wall tail recurrence to an arbitrary function
of squared excess by finite telescoping on the support of two transitions. -/
noncomputable section
namespace EdenTri.Sextic
open Finset
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 18000

def level (f : ℝ → ℝ) (a : Atm) := f (quad a)
def tray (f : ℝ → ℝ) (n : ℕ) (z : ℤ) (a : Atm) := f (clip n z a)
def jump (f : ℝ → ℝ) (n : ℕ) := f (((n:ℝ)+1)^2) - f ((n:ℝ)^2)

theorem tray_zero (f : ℝ → ℝ) (z : ℤ) :
    tray f 0 z = fun _ ↦ f 0 := by funext a; simp [tray,clip]

theorem tray_add (f : ℝ → ℝ) (n : ℕ) (z : ℤ) (x : Pt) :
    tray f (n+1) z (some x) =
      tray f n z (some x) + jump f n * tail (9+n-z) (some x) := by
  rw [tray,tray,clip_lead,clip_lead,tail]
  by_cases h : 9+(n:ℤ)-z < x.1
  · rw [if_pos h,min_eq_left (by omega),min_eq_left (by omega),Nat.cast_succ,jump]
    ring
  · rw [if_neg h,min_eq_right (by omega),min_eq_right (by omega),mul_zero,add_zero]

theorem layer (w : Weights) (f : ℝ → ℝ) (n : ℕ) (z : ℤ) :
    act w (tray f (n+1) z) =
      act w (tray f n z) + jump f n * act w (tail (9+n-z)) := by
  rw [← act_mul,← act_add]
  exact act_congr _ fun _ _ ↦ tray_add _ _ _ _

theorem maximum (w : Weights) :
    ∃ m : ℕ, ∀ u ∈ w, u.2.1 ≤ (m:ℤ)+9 := by
  induction w with
  | nil => exact ⟨0,by simp⟩
  | cons a w ih =>
    obtain ⟨k,h⟩ := ih
    refine ⟨max k a.2.1.toNat,?_⟩
    intro u hu
    rcases List.mem_cons.mp hu with rfl | t
    · omega
    · have := h _ t
      omega

theorem seen (w : Weights) (f : ℝ → ℝ) :
    ∃ n, act w (level f) = act w (tray f n 0) := by
  obtain ⟨m,h⟩ := maximum w
  exact ⟨m, (act_congr _ (fun u hu ↦ congrArg f (clip_done (h u hu)))).symm⟩

variable {G : Rule} {p : ℤ → ℝ}

theorem twice (w : Weights) (G : Rule) (f : ℝ → ℝ) :
    ∃ n, act w (fun a ↦ act (G ground a) (level f)) =
      act w (fun a ↦ act (G ground a) (tray f n 0)) := by
  obtain ⟨m,h⟩ := maximum (w.flatMap fun u ↦ G ground (some u.2))
  refine ⟨m,(act_congr _ ?_).symm⟩
  intro u hu
  apply act_congr
  intro v hv
  exact congrArg f (clip_done (h v (List.mem_flatMap.mpr ⟨u,hu,hv⟩)))

theorem start (g : Growth G) (d : FlatSteps G p) (f : ℝ → ℝ) :
    act (G ground none) (level f) = f 0 := by
  obtain ⟨n,a⟩ := seen (G ground none) f
  rw [a]
  clear a
  induction n with
  | zero => rw [tray_zero,act_const g]
  | succ n ih =>
    rw [layer,ih,d.start _ (by omega),mul_zero,add_zero]

theorem transfer (g : Growth G) (h : StencilLaw p) (d : FlatSteps G p)
    (a : Atm) (f : ℝ → ℝ) (n : ℕ) :
    act (G ground a) (fun b ↦ act (G ground b) (tray f n 0)) =
      ∑ z ∈ stencil, p z * act (G ground a) (tray f n z) := by
  induction n with
  | zero =>
    simp only [tray_zero,act_const g,← sum_mul,h.unit,one_mul]
  | succ n ih =>
    simp_rw [layer]
    rw [act_add,act_mul,ih,d.carry _ _ (by omega),sub_zero,mul_sum]
    conv_rhs => simp only [mul_add,sum_add_distrib]
    refine congrArg (_ + ·) ?_
    exact sum_congr rfl fun _ _ ↦ by ring

theorem transport (g : Growth G) (h : StencilLaw p) (d : FlatSteps G p)
    (a : Atm) (f : ℝ → ℝ) :
    ∃ n, act (G ground a) (fun b ↦ act (G ground b) (level f)) =
      act (G ground a) (fun b ↦ ∑ z ∈ stencil, p z * tray f n z b) := by
  obtain ⟨n,b⟩ := twice (G ground a) G f
  exact ⟨n,b.trans ((transfer g h d a f n).trans
    (act_weighted (G ground a) stencil p (tray f n)).symm)⟩

end EdenTri.Sextic
#print axioms EdenTri.Sextic.start
#print axioms EdenTri.Sextic.transfer
#print axioms EdenTri.Sextic.transport
