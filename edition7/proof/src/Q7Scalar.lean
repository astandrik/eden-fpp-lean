import AnisoPrice

/-! Keep the published five-bin crossing inequality. The larger comparison box
    and smaller local tolerance absorb the elementary second-moment cost. -/
noncomputable section
namespace EdenQuad.Final
open EdenSkew Real
set_option autoImplicit false
set_option maxHeartbeats 7500000
set_option maxRecDepth 18000

def grid : Grid := ⟨100000000000000000,6944000000,by decide +kernel⟩
def speed : ℝ := 248947596/10^8
def target : ℝ := 40169095996119/10^14

theorem lower
    (cross : ∀ L : ℕ, L ≤ 1000000000000000000 →
       ((L:ℝ)-1330000000)/speed ≤ EdenPlane.crossing 500000000000000000 L) :
    (40169095996119:ℝ)/10^14 ≤ EdenAxis.mu := by
  let u : ℝ := 1/224000000
  have logBound := EdenFitted.Rate.log_lb (x := u) (by unfold u; norm_num)
  have lg : 0 ≤ log (1+u) := log_nonneg (by unfold u; norm_num)
  have x := cross 399999993056000000 (by decide +kernel)
  have y := cross 400000000000000000 (by decide +kernel)
  have ax : target*u*grid.L + EdenSkew.cap ≤ EdenSkew.horizontal grid u := by
    change target*u*((399999993056000000:ℕ):ℝ)+EdenSkew.cap ≤
      log (1+u) * EdenPlane.crossing 500000000000000000 399999993056000000
    refine le_trans ?_ (mul_le_mul logBound x ?_ lg)
    all_goals norm_num [u,target,EdenSkew.cap,EdenFitted.Rate.odd3,Finset.sum_range_succ,speed]
  have ay : target*u*grid.L + EdenSkew.cap + gap ≤ EdenSkew.vertical grid u := by
    change target*u*((399999993056000000:ℕ):ℝ)+EdenSkew.cap+gap ≤
      log (1+u) * EdenPlane.crossing 500000000000000000 400000000000000000
    refine le_trans ?_ (mul_le_mul logBound y ?_ lg)
    all_goals norm_num [u,target,EdenSkew.cap,gap,EdenFitted.Rate.odd3,Finset.sum_range_succ,speed]
  have hu : 0 < u := by unfold u; norm_num
  have ha : 0 ≤ target*u := by unfold target; positivity
  have size : 40 ≤ target*u*(grid.L:ℝ) := by
    change 40 ≤ target*u*((399999993056000000:ℕ):ℝ)
    norm_num [u,target]
  have out := four hu ha size ax ay
  rw [mul_div_cancel_right₀ target hu.ne'] at out
  exact out

end EdenQuad.Final
#check EdenQuad.Final.lower
#print axioms EdenQuad.Final.lower
