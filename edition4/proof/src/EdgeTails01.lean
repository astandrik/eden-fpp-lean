import CurrentTails01
import PairViews01
import Inc01

/-! The full edge has constant lower tails and zero upper tails.
The reduced window uses the free continuation of both rows above the seam. -/

noncomputable section
namespace EdenForty
set_option autoImplicit false
set_option maxRecDepth 10000
set_option maxHeartbeats 3000000

theorem norm01_high_left63 (i x : ℤ) (t : Fin 4) (b : Atm) (hx : i+63 ≤ x) :
    norm01 i (some (x,t)) b = 0 := by
  have low : ∀ p : Pt, p.1 ≤ i+4 → j01 (some (x,t)) (some p) = -v01 :=
    fun p hp ↦ j01_far_neg x p.1 t p.2 (by omega)
  rcases b with _ | ⟨y,u⟩
  · have e : act (g01 i (some (x,t))) (j01 none) = v01 := by
      refine Eq.trans ?_ (Mixture.act_const growth01 i (some (x,t)) v01)
      unfold act
      apply congrArg List.sum
      apply List.map_congr_left
      exact fun p _ ↦ congrArg (p.1 * ·) (j01_empty_left p.2)
    rw [norm01, g01_blank_action i _ _ low, e, neg_add_cancel]
  · rw [norm01, g01_free_action i y u _ _ low, form01, shape01_free,
      g01, raw01_free i x t (by omega)]
    exact freeFlux01_cancel x y t u

theorem norm01_high_right63 (i x : ℤ) (t : Fin 4) (a : Atm) (hx : i+63 ≤ x) :
    norm01 i a (some (x,t)) = 0 := by
  rw [norm01_symm, norm01_high_left63 i x t a hx]

theorem edge01_norm (i : ℤ) (a b : Atm) :
    edge01 i a b = 2 * inc g01 join01 i (i+1) a b + s01 i a b - norm01 i a b := rfl

theorem edge01_low_left61 (i x : ℤ) (t : Fin 4) (b : Atm) (hx : x ≤ i-61) :
    edge01 i (some (x,t)) b = edge01 i none b := by
  rw [edge01_norm, edge01_norm, inc01_low_left i (i+1) x t b (by omega) (by omega),
    s01_low_left i x t b (by omega), norm01_low_left61 i x t b hx]

theorem edge01_low_right61 (i x : ℤ) (t : Fin 4) (a : Atm) (hx : x ≤ i-61) :
    edge01 i a (some (x,t)) = edge01 i a none := by
  rw [edge01_norm, edge01_norm, inc01_low_right i (i+1) x t a (by omega) (by omega),
    s01_low_right i x t a (by omega), norm01_low_right61 i x t a hx]

theorem edge01_high_left63 (i x : ℤ) (t : Fin 4) (b : Atm) (hx : i+63 ≤ x) :
    edge01 i (some (x,t)) b = 0 := by
  rw [edge01_norm, inc01_high_left i (i+1) x t b (by omega) (by omega),
    s01_high_left i x t b (by omega), norm01_high_left63 i x t b hx]
  ring

theorem edge01_high_right63 (i x : ℤ) (t : Fin 4) (a : Atm) (hx : i+63 ≤ x) :
    edge01 i a (some (x,t)) = 0 := by
  rw [edge01_norm, inc01_high_right i (i+1) x t a (by omega) (by omega),
    s01_high_right i x t a (by omega), norm01_high_right63 i x t a hx]
  ring

theorem edge01_low_left (i x : ℤ) (t : Fin 4) (b : Atm) (hx : x ≤ i-72) :
    edge01 i (some (x,t)) b = edge01 i none b :=
  edge01_low_left61 i x t b (by omega)

theorem edge01_low_right (i x : ℤ) (t : Fin 4) (a : Atm) (hx : x ≤ i-72) :
    edge01 i a (some (x,t)) = edge01 i a none :=
  edge01_low_right61 i x t a (by omega)

theorem edge01_high_left (i x : ℤ) (t : Fin 4) (b : Atm) (hx : i+100 < x) :
    edge01 i (some (x,t)) b = 0 :=
  edge01_high_left63 i x t b (by omega)

theorem edge01_high_right (i x : ℤ) (t : Fin 4) (a : Atm) (hx : i+100 < x) :
    edge01 i a (some (x,t)) = 0 :=
  edge01_high_right63 i x t a (by omega)

theorem edge01_tail_left (i : ℤ) (b : Atm) :
    Tail01 (i-60) (i+62) (fun a ↦ edge01 i a b) := by
  refine ⟨edge01 i none b, 0, ?_, ?_⟩
  · intro p h
    exact edge01_low_left61 i p.1 p.2 b (by omega)
  · intro p h
    exact edge01_high_left63 i p.1 p.2 b (by omega)

theorem edge01_tail_right (i : ℤ) (a : Atm) :
    Tail01 (i-60) (i+62) (edge01 i a) := by
  refine ⟨edge01 i a none, 0, ?_, ?_⟩
  · intro p h
    exact edge01_low_right61 i p.1 p.2 a (by omega)
  · intro p h
    exact edge01_high_right63 i p.1 p.2 a (by omega)

theorem edge01_finite (i : ℤ) (cap : ℝ) :
    (∀ x, view g01 (fun a ↦ edge01 i a none) x ≤ cap) ↔
      ∀ q : ViewBox01 (i-60) (i+62),
        view g01 (fun a ↦ edge01 i a none) (boxView01 q) ≤ cap :=
  view01_box_iff _ _ (by omega) _ (edge01_tail_left i none) (· ≤ cap)

end EdenForty

#check EdenForty.edge01_tail_left
#check EdenForty.edge01_tail_right
#print axioms EdenForty.norm01_high_left63
#print axioms EdenForty.edge01_low_left61
#print axioms EdenForty.edge01_low_right61
#print axioms EdenForty.edge01_high_left63
#print axioms EdenForty.edge01_high_right63
#print axioms EdenForty.edge01_tail_left
#print axioms EdenForty.edge01_tail_right
#print axioms EdenForty.edge01_finite
