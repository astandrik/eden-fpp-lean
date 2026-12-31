import BandJoint

/-! The mean at one million, conditional only on the two axial estimates. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open scoped Topology
noncomputable section
namespace EdenBands7
open EdenBands (price avg priceRope)
open Real EdenRect EdenMirror Finset
set_option autoImplicit false
set_option maxHeartbeats 4200000
set_option maxRecDepth 16000
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

def lower : ℝ := 40169095996119/10^14
def upper : ℝ := 10^17/244709030338783178
def ceiling : ℝ := 41269196/100
def rate : ℝ := 9372/10^6

theorem log_scale : (9328355288244:ℝ)/10^15 ≤ log (1+rate) := by
  refine le_trans ?_ (EdenFitted.Rate.log_lb (by norm_num [rate]))
  norm_num [EdenFitted.Rate.odd3,Finset.sum_range_succ,rate]

theorem log_size : log (7675:ℝ) ≤ 894572357559/10^11 := by
  have a := EdenFitted.Rate.log_lb (x:=517/7675) (by norm_num)
  rw [show (1:ℝ)+517/7675 = 2^13/7675 by norm_num,Real.log_div (by norm_num) (by norm_num),
    Real.log_pow] at a
  norm_num [EdenFitted.Rate.odd3,Finset.sum_range_succ] at a
  linarith only [a,Real.log_two_lt_d9]

theorem mean_top (lo : lower ≤ mu) (hi : mu ≤ upper) :
    (∫ w, point 1000000 w ∂law) < ceiling := by
  by_contra! bad
  have hb : ceiling/2 ≤ avg (2*500000)/2 := div_le_div_of_nonneg_right bad (by norm_num)
  have p := price (by decide +kernel : 0 < (500000:ℕ))
    (by decide +kernel : 0 < (134:ℕ)) (by norm_num [rate] : 0<rate)
    hb lo (J:=3834) (by norm_num [ceiling,lower]) (by
      unfold lower
      linarith only [log_scale])
  norm_num [priceRope,ceiling] at p
  have z := log_scale
  unfold upper at hi
  unfold rate at p z
  linarith only [p,hi,z,log_size]

local instance : IsProbabilityMeasure IndependentAxis.law := IndependentAxis.probability
theorem mean (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    40169095996119/10^8 ≤ (∫ w, IndependentAxis.passage 1000000 w ∂IndependentAxis.law) ∧
    (∫ w, IndependentAxis.passage 1000000 w ∂IndependentAxis.law) < 41269196/100 := by
  rw [IndependentAxis.raw_mean]
  refine ⟨?_,mean_top lo hi⟩
  have h := EdenAxis.mu_le_mean 1000000
  rw [Nat.cast_ofNat] at h
  unfold lower at lo
  linarith only [lo,h]


end EdenBands7
#print axioms EdenBands7.mean_top
#print axioms EdenBands7.mean
