import Q7ClipFlux
import Q7ClipStable

/-! Exact support of the one-sided price, using the centered flux threshold
27 and the last potentially altered output at height four. -/
noncomputable section
namespace EdenQuad.Clip
open Paid
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 5000000

def totalFlux (i : Row) (a b : Atm) : ℝ :=
  act (G i b) (j01 a) + act (G i a) (j01 b)

theorem totalFlux_symm (i : Row) (a b : Atm) :
    totalFlux i a b = totalFlux i b a := add_comm _ _

theorem on_row (i : Row) (b : Atm) (f : Atm → ℝ) (c : ℝ)
    (h : ∀ p ∈ G i b, f (some p.2) = c) : act (G i b) f = c := by
  refine Eq.trans ?_ (act_const growth i b c)
  unfold act
  apply congrArg List.sum
  apply List.map_congr_left
  exact fun p hp ↦ congrArg (p.1 * ·) (h p hp)

theorem totalFlux_low (i : Row) (x : ℤ) (s : Fin 4) (b : Atm) (hx : x ≤ i.h-29) :
    totalFlux i (some (x,s)) b = totalFlux i none b := by
  have h : act (G i b) (j01 (some (x,s))) = v01 := by
    apply on_row
    intro p hp
    have m := min_level i b p hp
    exact j01_far x p.2.1 s p.2.2 (by omega)
  have g : act (G i b) (j01 none) = v01 :=
    on_row i b _ v01 (fun p _ ↦ j01_empty_left p.2)
  rw [totalFlux,totalFlux,G_low i x s (by omega),h,g]

theorem totalFlux_high (i : Row) (x : ℤ) (s : Fin 4) (b : Atm) (hx : i.h+31 ≤ x) :
    totalFlux i (some (x,s)) b = 0 := by
  have low : ∀ p : Pt, p.1 ≤ i.h+4 → j01 (some (x,s)) (some p) = -v01 :=
    fun p hp ↦ j01_far_neg x p.1 s p.2 (by omega)
  rcases b with _ | ⟨y,t⟩
  · rw [totalFlux,blank_action i _ _ low,
      on_row i (some (x,s)) (j01 none) v01 (fun p _ ↦ j01_empty_left p.2),neg_add_cancel]
  · rw [totalFlux,free_action i y t _ _ low,G_high i x s (by omega)]
    exact freeFlux01_cancel x y s t

theorem edge_form (i : Row) (a b : Atm) :
    edge01 i a b = 2 * inc G join01 i (east i) a b + s01 i a b - totalFlux i a b := rfl

theorem edge_first_low (i : Row) (x : ℤ) (s : Fin 4) (b : Atm) (hx : x ≤ i.h-29) :
    edge01 i (some (x,s)) b = edge01 i none b := by
  rw [edge_form,edge_form,
    inc_low_left i (east i) x s b (by simp [east]) (by omega),
    s_low_left i x s b (by omega),totalFlux_low i x s b hx]

theorem edge_second_low (i : Row) (x : ℤ) (s : Fin 4) (a : Atm) (hx : x ≤ i.h-29) :
    edge01 i a (some (x,s)) = edge01 i a none := by
  rw [edge_form,edge_form,
    inc_low_right i (east i) x s a (by simp [east]) (by omega),
    s_low_right i x s a (by omega),totalFlux_symm i a,totalFlux_low i x s a hx,
    totalFlux_symm i none a]

theorem edge_first_high (i : Row) (x : ℤ) (s : Fin 4) (b : Atm) (hx : i.h+31 ≤ x) :
    edge01 i (some (x,s)) b = 0 := by
  rw [edge_form,
    inc_high_left i (east i) x s b (by simp [east]) (by simp only [east]; omega),
    s_high_left i x s b (by omega),totalFlux_high i x s b hx]
  ring

theorem edge_second_high (i : Row) (x : ℤ) (s : Fin 4) (a : Atm) (hx : i.h+31 ≤ x) :
    edge01 i a (some (x,s)) = 0 := by
  rw [edge_form,
    inc_high_right i (east i) x s a (by simp [east]) (by simp only [east]; omega),
    s_high_right i x s a (by omega),totalFlux_symm i a,totalFlux_high i x s a hx]
  ring

theorem edgeInt_first_low (i : Row) (x : ℤ) (s : Fin 4) (b : Atm) (hx : x ≤ i.h-29) :
    edgeInt01 i (some (x,s)) b = edgeInt01 i none b := by
  have h := edge_first_low i x s b hx
  rw [edge01_eq,edge01_eq] at h
  exact_mod_cast (div_left_inj' fd01_pos.ne').mp h

theorem edgeInt_first_high (i : Row) (x : ℤ) (s : Fin 4) (b : Atm) (hx : i.h+31 ≤ x) :
    edgeInt01 i (some (x,s)) b = 0 := by
  have h := edge_first_high i x s b hx
  rw [edge01_eq,div_eq_iff fd01_pos.ne',zero_mul] at h
  exact_mod_cast h

end EdenQuad.Clip
#print axioms EdenQuad.Clip.edge_first_low
#print axioms EdenQuad.Clip.edge_first_high
#print axioms EdenQuad.Clip.edgeInt_first_low
#print axioms EdenQuad.Clip.edgeInt_first_high
