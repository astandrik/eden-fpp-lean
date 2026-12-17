import EdgeTails01

/-! Exact low and high contact tails, including the vertical interval and both row orders. -/

noncomputable section
namespace EdenForty
set_option autoImplicit false
set_option maxRecDepth 10000
set_option maxHeartbeats 3500000

private def sidePT01 (i j : ℤ) (a b : Atm) : ℝ :=
  edge01 i a b + 4 * ∑ k ∈ Finset.Ioc i j, inc g01 join01 i k a b

private theorem sidePT01_low (i j x : ℤ) (t : Fin 4) (a : Atm) (hx : x ≤ i-61) :
    sidePT01 i j (some (x,t)) a = sidePT01 i j none a := by
  unfold sidePT01
  rw [edge01_low_left61 i x t a hx]
  congr 2
  apply Finset.sum_congr rfl
  intro k hk
  obtain ⟨hl,_⟩ := Finset.mem_Ioc.mp hk
  exact inc01_low_left i k x t a hl.le (by omega)

private theorem sidePT01_high_left (i j x : ℤ) (t : Fin 4) (a : Atm)
    (hx : max i j + 63 ≤ x) : sidePT01 i j (some (x,t)) a = 0 := by
  unfold sidePT01
  rw [edge01_high_left63 i x t a (by omega)]
  have z : ∑ k ∈ Finset.Ioc i j, inc g01 join01 i k (some (x,t)) a = 0 := by
    apply Finset.sum_eq_zero
    intro k hk
    obtain ⟨hl,hu⟩ := Finset.mem_Ioc.mp hk
    exact inc01_high_left i k x t a hl.le (by omega)
  rw [z, mul_zero, add_zero]

private theorem sidePT01_high_right (i j x : ℤ) (t : Fin 4) (a : Atm)
    (hx : max i j + 63 ≤ x) : sidePT01 i j a (some (x,t)) = 0 := by
  unfold sidePT01
  rw [edge01_high_right63 i x t a (by omega)]
  have z : ∑ k ∈ Finset.Ioc i j, inc g01 join01 i k a (some (x,t)) = 0 := by
    apply Finset.sum_eq_zero
    intro k hk
    obtain ⟨hl,hu⟩ := Finset.mem_Ioc.mp hk
    exact inc01_high_right i k x t a hl.le (by omega)
  rw [z, mul_zero, add_zero]

private theorem swapPT01 (i j : ℤ) (a b : Atm) :
    contact g01 join01 edge01 i j a b = contact g01 join01 edge01 j i b a :=
  add_comm _ _

/-- At a low input the opposite face reads exactly the blank row. No hypothesis
on the heights in that blank row is needed. -/
theorem contact01_first_low (i j x : ℤ) (t : Fin 4) (b : Atm) (hx : x ≤ i-61) :
    contact g01 join01 edge01 i j (some (x,t)) b =
    contact g01 join01 edge01 i j none b := by
  have eq : sidePT01 i j (some (x,t)) = sidePT01 i j none :=
    funext fun a ↦ sidePT01_low i j x t a hx
  have empty : g01 i (some (x,t)) = g01 i none := by
    rw [g01, g01, raw01_low i x t (by omega), raw01_none]
  change act (g01 j b) (sidePT01 i j (some (x,t))) +
      act (g01 i (some (x,t))) (sidePT01 j i b) =
    act (g01 j b) (sidePT01 i j none) + act (g01 i none) (sidePT01 j i b)
  rw [eq, empty]

theorem contact01_second_low (i j x : ℤ) (t : Fin 4) (a : Atm) (hx : x ≤ j-61) :
    contact g01 join01 edge01 i j a (some (x,t)) =
    contact g01 join01 edge01 i j a none := by
  rw [swapPT01 i j, contact01_first_low j i x t a hx, swapPT01 j i]

/-- A free row moves at most nine levels from its input. A gap of 72 therefore
leaves a gap of at least 63 at the opposite face, including its vertical sum. -/
theorem contact01_first_high (i j x : ℤ) (t : Fin 4) (b : Atm)
    (hx : max i j + 72 ≤ x) : contact g01 join01 edge01 i j (some (x,t)) b = 0 := by
  have eq : sidePT01 i j (some (x,t)) = (fun _ ↦ 0) :=
    funext fun a ↦ sidePT01_high_left i j x t a (by omega)
  have free : g01 i (some (x,t)) = form01 (freeIndex01 t) x := by
    rw [g01, raw01_free i x t (by omega), form01, shape01_free]
  change act (g01 j b) (sidePT01 i j (some (x,t))) +
    act (g01 i (some (x,t))) (sidePT01 j i b) = 0
  rw [eq, Mixture.act_const growth01, zero_add, free]
  apply act_form01_const
  intro p hp _
  have hlo := (shape01_bounds (freeIndex01 t)).1
  exact sidePT01_high_right j i p.1 p.2 b (by omega)

theorem contact01_second_high (i j x : ℤ) (t : Fin 4) (a : Atm)
    (hx : max i j + 72 ≤ x) : contact g01 join01 edge01 i j a (some (x,t)) = 0 := by
  rw [swapPT01 i j]
  exact contact01_first_high j i x t a (by omega)

theorem contact01_tail_left (d : ℤ) (b : Atm) (hd : 0 ≤ d) :
    Tail01 (-d-61) 71 (fun a ↦ contact g01 join01 edge01 (-d) 0 a b) := by
  refine ⟨contact g01 join01 edge01 (-d) 0 none b, 0, ?_, ?_⟩
  · intro p hp
    exact contact01_first_low (-d) 0 p.1 p.2 b (by omega)
  · intro p hp
    exact contact01_first_high (-d) 0 p.1 p.2 b (by omega)

theorem contact01_tail_right (d : ℤ) (a : Atm) (hd : 0 ≤ d) :
    Tail01 (-61) 71 (contact g01 join01 edge01 (-d) 0 a) := by
  refine ⟨contact g01 join01 edge01 (-d) 0 a none, 0, ?_, ?_⟩
  · intro p hp
    exact contact01_second_low (-d) 0 p.1 p.2 a (by omega)
  · intro p hp
    exact contact01_second_high (-d) 0 p.1 p.2 a (by omega)

theorem contact01_box_iff (d : ℤ) (hd : 0 ≤ d) (P : ℝ → Prop) :
    (∀ x y, P (view g01
      (fun a ↦ view g01 (contact g01 join01 edge01 (-d) 0 a) y) x)) ↔
    ∀ (p : ViewBox01 (-d-61) 71) (q : ViewBox01 (-61) 71),
      P (view g01 (fun a ↦ view g01 (contact g01 join01 edge01 (-d) 0 a)
        (boxView01 q)) (boxView01 p)) :=
  view01_pair_iff (contact g01 join01 edge01 (-d) 0) (-d-61) 71 (-61) 71
    (by omega) (by omega) (fun b ↦ contact01_tail_left d b hd)
    (fun a ↦ contact01_tail_right d a hd) P

theorem contact01_box_le (d : ℤ) (hd : 0 ≤ d) (η : ℝ) :
    (∀ x y, view g01 (fun a ↦ view g01 (contact g01 join01 edge01 (-d) 0 a) y) x ≤ η) ↔
    ∀ (p : ViewBox01 (-d-61) 71) (q : ViewBox01 (-61) 71),
      view g01 (fun a ↦ view g01 (contact g01 join01 edge01 (-d) 0 a)
        (boxView01 q)) (boxView01 p) ≤ η :=
  contact01_box_iff d hd (· ≤ η)

end EdenForty

#check EdenForty.contact01_tail_left
#check EdenForty.contact01_tail_right
#check EdenForty.contact01_box_le
#print axioms EdenForty.contact01_first_low
#print axioms EdenForty.contact01_first_high
#print axioms EdenForty.contact01_tail_left
#print axioms EdenForty.contact01_tail_right
#print axioms EdenForty.contact01_box_iff
#print axioms EdenForty.contact01_box_le
