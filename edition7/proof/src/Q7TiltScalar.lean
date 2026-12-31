import AnisoPrice

/-! Keep the published five-bin crossing inequality. The larger comparison box
    and smaller local tolerance absorb the elementary second-moment cost. -/
noncomputable section
namespace EdenQuad.FinalTilt
open EdenSkew Real
set_option autoImplicit false
set_option maxHeartbeats 7500000
set_option maxRecDepth 18000

def grid : Grid := ⟨116700000000000000,7180126311,by decide +kernel⟩
def speed : ℝ := 2489471315652933131/10^18
def target : ℝ := 40169171120966/10^14

theorem lower
    (cross : ∀ L : ℕ, L ≤ 1167000000000000000 →
       ((L:ℝ)-1430614153)/speed ≤ EdenPlane.crossing 583500000000000000 L) :
    (40169171120966:ℝ)/10^14 ≤ EdenAxis.mu := by
  let u : ℝ := 1/241355417
  have logBound := EdenFitted.Rate.log_lb (x := u) (by unfold u; norm_num)
  have lg : 0 ≤ log (1+u) := log_nonneg (by unfold u; norm_num)
  have x := cross 466799992819873689 (by decide +kernel)
  have y := cross 466800000000000000 (by decide +kernel)
  have ax : target*u*grid.L + EdenSkew.cap ≤ EdenSkew.horizontal grid u := by
    change target*u*((466799992819873689:ℕ):ℝ)+EdenSkew.cap ≤
      log (1+u) * EdenPlane.crossing 583500000000000000 466799992819873689
    refine le_trans ?_ (mul_le_mul logBound x ?_ lg)
    all_goals norm_num [u,target,EdenSkew.cap,EdenFitted.Rate.odd3,Finset.sum_range_succ,speed]
  have ay : target*u*grid.L + EdenSkew.cap + gap ≤ EdenSkew.vertical grid u := by
    change target*u*((466799992819873689:ℕ):ℝ)+EdenSkew.cap+gap ≤
      log (1+u) * EdenPlane.crossing 583500000000000000 466800000000000000
    refine le_trans ?_ (mul_le_mul logBound y ?_ lg)
    all_goals norm_num [u,target,EdenSkew.cap,gap,EdenFitted.Rate.odd3,Finset.sum_range_succ,speed]
  have hu : 0 < u := by unfold u; norm_num
  have ha : 0 ≤ target*u := by unfold target; positivity
  have size : 40 ≤ target*u*(grid.L:ℝ) := by
    change 40 ≤ target*u*((466799992819873689:ℕ):ℝ)
    norm_num [u,target]
  have out := four hu ha size ax ay
  rw [mul_div_cancel_right₀ target hu.ne'] at out
  exact out

end EdenQuad.FinalTilt
#check EdenQuad.FinalTilt.lower
#print axioms EdenQuad.FinalTilt.lower
