import BandLimit
import BandFirst
import SquareTails
import FitWRate

/-! A point estimate for the mean and early arrival anywhere on the line. Both are conditional only on the two axial inequalities. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open scoped Topology
noncomputable section
namespace EdenBands
open Real EdenRect EdenMirror Finset
set_option autoImplicit false
set_option maxHeartbeats 4200000
set_option maxRecDepth 16000
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

def lower : ℝ := 401430268786/10^12
def upper : ℝ := 10^17/244506386786418781
def ceiling : ℝ := 41303255/100
def rate : ℝ := 9365/10^6

theorem log_scale : (9321420259:ℝ)/10^12 ≤ log (1+rate) := by
  refine le_trans ?_ (EdenFitted.Rate.log_lb (by norm_num [rate]))
  norm_num [EdenFitted.Rate.odd3,Finset.sum_range_succ,rate]

theorem log_size : log (7629:ℝ) ≤ 8939713/10^6 := by
  have a := EdenFitted.Rate.log_lb (x:=563/7629) (by norm_num)
  rw [show (1:ℝ)+563/7629 = 2^13/7629 by norm_num,Real.log_div (by norm_num) (by norm_num),
    Real.log_pow] at a
  norm_num [EdenFitted.Rate.odd3,Finset.sum_range_succ] at a
  linarith only [a,Real.log_two_lt_d9]

theorem mean_top (lo : lower ≤ mu) (hi : mu ≤ upper) :
    (∫ w, point 1000000 w ∂law) < ceiling := by
  by_contra! bad
  have hb : ceiling/2 ≤ avg (2*500000)/2 := div_le_div_of_nonneg_right bad (by norm_num)
  have p := price (by decide +kernel : 0 < (500000:ℕ))
    (by decide +kernel : 0 < (135:ℕ)) (by norm_num [rate] : 0<rate)
    hb lo (J:=3811) (by norm_num [ceiling,lower]) (by
      unfold lower
      linarith only [log_scale])
  norm_num [priceRope,ceiling] at p
  have z := log_scale
  unfold upper at hi
  unfold rate at p z
  linarith only [p,hi,z,log_size]

theorem short_time {L g J : ℕ} {m s : ℝ}
    (hg : 0<g) (hs : 0<s) (hm : m≤mu) (pos : 0≤m) (hj : L+g ≤ g*J)
    (pay : 1/3 ≤ log (1+s) * (m*g)) (a : ℝ) :
    law.real {w | line L w < a} ≤
      (2*J+7) * exp (s*a - log (1+s)*(m*L-priceRope (g-1)/2)) := by
  have u := line_exp (L:=L) (J:=J) (B:=m*L+priceRope (g-1)/2) hg hs
    (fun f _ ↦ first_invoice f hm pos hj) pay
  rw [show m*L + priceRope (g-1)/2 - priceRope (g-1) = m*L-priceRope (g-1)/2 by ring] at u
  rw [show s*a-log (1+s)*(m*L-priceRope (g-1)/2) =
      -log (1+s)*(m*L-priceRope (g-1)/2) - -s*a by ring]
  refine EdenV4.exp_tail (X:=fun w ↦ -s*line L w)
    ((line_moments L).exp_integrable (by linarith : -s<1)) ?_ u
  exact fun w hw ↦ mul_le_mul_of_nonpos_left (le_of_lt hw) (neg_nonpos.mpr hs.le)

end EdenBands
#print axioms EdenBands.mean_top
#print axioms EdenBands.short_time
