import Shift01
import PairTails01
import Bounds01
import Glue01

/-! A literal finite reduction for the two-mark lower certificate.
The limits and the upper endpoint use the same law of undirected bonds. -/
noncomputable section
namespace EdenForty
open MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192

def Ends40 (η : ℝ) : Prop :=
  ∀ p : ViewBox01 (-60) 62, endPrice01 0 (boxView01 p) ≤ η

def Plane40 (d : ℤ) (η : ℝ) : Prop :=
  ∀ (p : ViewBox01 (-d-61) 71) (q : ViewBox01 (-61) 71),
    pairPrice01 (-d) 0 (boxView01 p) (boxView01 q) ≤ η

def Grid40 (η : ℝ) : Prop :=
  Ends40 η ∧ ∀ d : Fin 17, Plane40 (d.val : ℤ) η

theorem end40_all {η : ℝ} (he : Ends40 η) (i : ℤ) (x : View) : endPrice01 i x ≤ η := by
  have base (v : View) : endPrice01 0 v ≤ η := (edge01_finite 0 η).2 he v
  have e := endPrice01_shift i 0 (shiftView01 (-i) x)
  rw [add_zero, shiftView01_cancel] at e
  exact e.le.trans (base _)

theorem order40_all {η : ℝ} (hp : ∀ d : Fin 17, Plane40 (d.val : ℤ) η)
    (i j : ℤ) (hij : i ≤ j) (x y : View) :
    pairPrice01 i j x y ≤ η := by
  have base (d : Fin 17) (u w : View) : pairPrice01 (-(d.val : ℤ)) 0 u w ≤ η :=
    (contact01_box_le d.val (by omega) η).2 (hp d) u w
  have shift := pairPrice01_shift j (i-j) 0 (shiftView01 (-j) x) (shiftView01 (-j) y)
  rw [add_zero, show j + (i-j) = i by omega, shiftView01_cancel, shiftView01_cancel] at shift
  rw [shift]
  by_cases h : i-j ≤ -16
  · rw [pairPrice01_gap _ h]
    exact base 16 _ _
  · let k : Fin 17 := ⟨(j-i).toNat, by omega⟩
    rw [show i-j = -(k.val : ℤ) by unfold k; dsimp; omega]
    exact base k _ _

theorem local40 {η : ℝ} (h : Grid40 η) : Local g01 join01 edge01 η where
  edge := end40_all h.1
  pair := by
    intro i j x y
    change pairPrice01 i j x y ≤ η
    rcases le_total i j with a | a
    · exact order40_all h.2 i j a x y
    rw [pairPrice01_flip]
    exact order40_all h.2 j i a y x

theorem of_finite_checks (h : Grid40 (1/10^12)) :
    (2 : ℝ)/5 < EdenAxis.mu ∧ EdenAxis.mu < 41/100 :=
  ⟨two_fifths glue01 (local40 h), Eden897.upper.trans_lt (by norm_num)⟩

theorem of_fine_checks (h : Grid40 (1/10^15)) :
    (40023 : ℝ)/100000 < EdenAxis.mu ∧
    EdenAxis.mu ≤ 10000000000000000000000000000/24395186016480318590202839368 :=
  ⟨stronger01 glue01 (local40 h), Eden897.upper⟩

theorem square_lattice_from_grid (h : Grid40 (1/10^12)) :
    ∃! c : ℝ, (2 : ℝ)/5 < c ∧ c < 41/100 ∧
      (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
      (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0) :=
  limits_of_lower (of_finite_checks h).1

end EdenForty
#check EdenForty.square_lattice_from_grid
#print axioms EdenForty.local40
#print axioms EdenForty.of_finite_checks
#print axioms EdenForty.of_fine_checks
#print axioms EdenForty.square_lattice_from_grid
