import WalkClaims
import EdenSuite

/-! Final statement on the simple graph. The same deterministic constant and
the same product law apply throughout, including the joint event. -/
open MeasureTheory Filter OAI.CompanionFPP
open scoped Topology
namespace EdenWalk
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem all :
    (∃! μ : ℝ, EdenCommon.First μ ∧ EdenCommon.Third μ ∧ Convergence μ) ∧
    Intervals ∧ Tails ∧ 384334085775197/1000000000 < ∫ w, point 1000000 w ∂law := by
  obtain ⟨⟨μ, ⟨a, b, lim⟩, _⟩, s, t, m⟩ := EdenSuite.all_results
  obtain ⟨ν, ⟨_, _, lim', l1⟩, _⟩ := EdenSuite.mean_convergence
  have eq := EdenCommon.only_limit lim' lim
  subst ν
  have h := (converge_iff μ).mpr ⟨lim, l1⟩
  exact ⟨⟨μ, ⟨a, b, h⟩, fun _ y ↦ unique y.2.2 h⟩, intervals_iff.mpr s,
    tails_iff.mpr t, by rw [mean]; exact m⟩

/-- Expanded type. Point and line are evaluated on the same field. -/
theorem lattice_results :
    (∃! μ : ℝ,
      (3843339737/10000000000 ≤ μ ∧ μ ≤ 434953314/1000000000 ∧
        2299097/1000000 ≤ 1/μ ∧ 1/μ ≤ 2601904/1000000) ∧
      (Real.log (100/59) / (4321247915177881/3147649367500000) ≤ μ ∧
        μ ≤ 1739813255/4000000043 ∧
        384334085775197/1000000000000000 < μ ∧ μ < 434953309074252/1000000000000000 ∧
        229909734938/100000000000 < 1/μ ∧ 1/μ < 260190297195/100000000000) ∧
      (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ point n w / n) atTop (𝓝 μ)) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |point n w / n - μ| ∂law) atTop (𝓝 0)) ∧
    ((3843339737/10000 ≤ (∫ w, point 1000000 w ∂law) ∧
      (∫ w, point 1000000 w ∂law) ≤ 437508362247/10^6) ∧
      995040162892/10^12 ≤ law.real {w | 384326 ≤ line 1000000 w ∧ line 1000000 w ≤ 435712} ∧
      995022872069/10^12 ≤ law.real {w | 384326 ≤ point 1000000 w ∧ point 1000000 w ≤ 439102} ∧
      995073164971/10^12 ≤ law.real {w | (384326 ≤ line 1000000 w ∧ line 1000000 w ≤ 435810) ∧
        (384326 ≤ point 1000000 w ∧ point 1000000 w ≤ 439165)}) ∧
    (law.real {w | line 1000000 w ≤ 384326} ≤ 17615828/10^12 ∧
      law.real {w | 435712 ≤ line 1000000 w} ≤ 4942221280/10^12 ∧
      law.real {w | 439102 ≤ point 1000000 w} ≤ 4959512103/10^12 ∧
      law.real {w | 435810 ≤ line 1000000 w} ≤ 1253343628/10^12 ∧
      law.real {w | 439165 ≤ point 1000000 w} ≤ 3660463391/10^12) ∧
    384334085775197/1000000000 < ∫ w, point 1000000 w ∂law := all

end EdenWalk

#check EdenWalk.lattice_results
#print axioms EdenWalk.all
#print axioms EdenWalk.lattice_results
