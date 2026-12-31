import FiveOptima7
import ArticleRim7

/- The additional bound on the size of a witness is a conclusion about
one fixed family of certificates. The time interval is unconditional. -/
namespace PhysicalResult7
open Box7
set_option autoImplicit false

theorem actual_signs : Port7.Tests revised :=
  Port7.present_signs.mpr EdenUpper1329.all_signs

theorem complete :
    ((40169171120966 : ℝ)/10^14 ≤ EdenAxis.mu ∧
     EdenAxis.mu ≤ (10:ℝ)^17 / 244709083731903178) ∧
    Port7.Tests revised ∧ within 1033631834952 revised ∧
    Port7.speedNumber revised = 244709083731903178 ∧
    ∀ (x : Change) (r : ℤ), Port7.Tests x → within r x →
      (10^24 < 4086485 * Port7.speedNumber x → 1008067821833 ≤ r) ∧
      (244709083731903178 ≤ Port7.speedNumber x →
        1010792161688 ≤ r ∧ 100000 * 1033631834952 < 102260 * r) :=
  ⟨EdenArticle7.bounds, actual_signs, (Box7.size _).mpr le_rfl,
    Port7.speed_revised, Port7.necessary_radii⟩

theorem least_radius :
    ∃! m : ℕ, (∀ r : ℕ, Port7.Budget.feasible r ↔ m ≤ r) ∧
      1010792161688 ≤ m ∧ m ≤ 1033631834952 ∧
      100000 * 1033631834952 < 102260 * m :=
  Port7.Budget.least actual_signs

theorem price_comparison :
    EdenAxis.mu ≤ (10:ℝ)^17/244709083731903178 ∧ Port7.Tests revised ∧
    ∀ x : Change, Port7.Tests x → within 1035000000000 x →
      244709083731903178 ≤ Port7.speedNumber x →
      let p := (10:ℝ)^17 / (Port7.speedNumber x:ℝ)
      0 ≤ (10:ℝ)^17/244709083731903178 - p ∧
      (10:ℝ)^17/244709083731903178 - p < 119 / 10^12 := by
  refine ⟨EdenArticle7.upper, actual_signs, ?_⟩
  intro x t r z
  exact ⟨(Port7.Budget.price_limit x t r (Port7.speed_revised.le.trans z)).1,
    (Port7.Tight.limit x t (by omega)).2 r⟩


theorem interval_and_limit :
    ((40169171120966 : ℝ)/10^14 ≤ EdenAxis.mu ∧
     EdenAxis.mu ≤ (10:ℝ)^17 / 244709083731903178) ∧
    Port7.Tests revised ∧ within 1033631834952 revised ∧
    Port7.speedNumber revised = 244709083731903178 ∧
    (∀ x : Change, Port7.Tests x → Port7.speedNumber x ≤ 244709110505787990) ∧
    ∀ x : Change, Port7.Tests x → 0 < Port7.speedNumber x →
      let p := (10:ℝ)^17 / (Port7.speedNumber x:ℝ)
      (40864845527536 : ℝ)/10^14 < p ∧
      (10:ℝ)^17 / 244709083731903178 - p < 44711/10^12 ∧
      (within 1035000000000 x → (10:ℝ)^17 / 244709083731903178 - p < 119/10^12) :=
  ⟨EdenArticle7.bounds, actual_signs, (Box7.size _).mpr le_rfl, Port7.speed_revised,
    Port7.Tight.speed, fun x h p => ⟨Port7.Tight.floor x h p,Port7.Tight.limit x h p⟩⟩

#check interval_and_limit
#print axioms interval_and_limit

#check least_radius
#check price_comparison
#check complete
#print axioms least_radius
#print axioms price_comparison
#print axioms actual_signs
#print axioms complete
#print axioms EdenArticle7.joint_rim
end PhysicalResult7
