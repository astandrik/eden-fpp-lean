import T2Result

/-! The original edge field and its globally nonnegative representative
agree simultaneously on all countably many edges almost surely. -/
noncomputable section
namespace EdenTails
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter Set EdenAxis
set_option maxHeartbeats 2200000
set_option maxRecDepth 8192

abbrev rawLaw := Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1)
def rawPoint (n : ℕ) (w : Sample) := passageTime w 0 ((n:ℤ),0)
def rawLine (n : ℕ) (w : Sample) := ⨅ y : ℤ, passageTime w 0 ((n:ℤ),y)

theorem ae_model (n : ℕ) :
    ∀ᵐ w ∂rawLaw, rawLine n w = line n w ∧ rawPoint n w = point n w := by
  filter_upwards [ae_weights] with w he
  rw [point,line,axis_scale,he]
  exact ⟨rfl,rfl⟩

theorem raw_probability (n : ℕ) (F : ℝ → ℝ → Prop) :
    rawLaw.real {w | F (rawLine n w) (rawPoint n w)} =
      EdenAxis.law.real {w | F (line n w) (point n w)} := by
  apply congrArg ENNReal.toReal
  change rawLaw _ = rawLaw _
  apply measure_congr
  filter_upwards [ae_model n] with w h
  change F (rawLine n w) (rawPoint n w) = F (line n w) (point n w)
  rw [h.1,h.2]

theorem raw_mean (n : ℕ) :
    (∫ w, rawPoint n w ∂rawLaw) = ∫ w, point n w ∂EdenAxis.law :=
  integral_congr_ae (by filter_upwards [ae_model n] with w h using h.2)

theorem theorem2_raw
    (line712 : EdenAxis.law.real {w | 435712 ≤ line 1000000 w} ≤ 4942221280/10^12)
    (point102 : EdenAxis.law.real {w | 439102 ≤ point 1000000 w} ≤ 4959512103/10^12)
    (line810 : EdenAxis.law.real {w | 435810 ≤ line 1000000 w} ≤ 1253343628/10^12)
    (point165 : EdenAxis.law.real {w | 439165 ≤ point 1000000 w} ≤ 3660463391/10^12)
    (mean : (∫ w, point 1000000 w ∂EdenAxis.law) ≤ 437508362247/10^6) :
    (3843339737/10000 ≤ (∫ w, rawPoint 1000000 w ∂rawLaw) ∧
      (∫ w, rawPoint 1000000 w ∂rawLaw) ≤ 437508362247/10^6) ∧
    995040162892/10^12 ≤ rawLaw.real
      {w | 384326 ≤ rawLine 1000000 w ∧ rawLine 1000000 w ≤ 435712} ∧
    995022872069/10^12 ≤ rawLaw.real
      {w | 384326 ≤ rawPoint 1000000 w ∧ rawPoint 1000000 w ≤ 439102} ∧
    995073164971/10^12 ≤ rawLaw.real
      {w | (384326 ≤ rawLine 1000000 w ∧ rawLine 1000000 w ≤ 435810) ∧
           (384326 ≤ rawPoint 1000000 w ∧ rawPoint 1000000 w ≤ 439165)} := by
  rw [raw_mean,
    raw_probability 1000000 (fun l _ ↦ 384326 ≤ l ∧ l ≤ 435712),
    raw_probability 1000000 (fun _ p ↦ 384326 ≤ p ∧ p ≤ 439102),
    raw_probability 1000000 (fun l p ↦
      (384326 ≤ l ∧ l ≤ 435810) ∧ (384326 ≤ p ∧ p ≤ 439165))]
  exact theorem2 line712 point102 line810 point165 mean

theorem theorem2_original
    (line712 : rawLaw.real {w | 435712 ≤ rawLine 1000000 w} ≤ 4942221280/10^12)
    (point102 : rawLaw.real {w | 439102 ≤ rawPoint 1000000 w} ≤ 4959512103/10^12)
    (line810 : rawLaw.real {w | 435810 ≤ rawLine 1000000 w} ≤ 1253343628/10^12)
    (point165 : rawLaw.real {w | 439165 ≤ rawPoint 1000000 w} ≤ 3660463391/10^12)
    (mean : (∫ w, rawPoint 1000000 w ∂rawLaw) ≤ 437508362247/10^6) :
    (3843339737/10000 ≤ (∫ w, rawPoint 1000000 w ∂rawLaw) ∧
      (∫ w, rawPoint 1000000 w ∂rawLaw) ≤ 437508362247/10^6) ∧
    995040162892/10^12 ≤ rawLaw.real
      {w | 384326 ≤ rawLine 1000000 w ∧ rawLine 1000000 w ≤ 435712} ∧
    995022872069/10^12 ≤ rawLaw.real
      {w | 384326 ≤ rawPoint 1000000 w ∧ rawPoint 1000000 w ≤ 439102} ∧
    995073164971/10^12 ≤ rawLaw.real
      {w | (384326 ≤ rawLine 1000000 w ∧ rawLine 1000000 w ≤ 435810) ∧
           (384326 ≤ rawPoint 1000000 w ∧ rawPoint 1000000 w ≤ 439165)} := by
  rw [raw_probability 1000000 (fun l _ ↦ 435712 ≤ l)] at line712
  rw [raw_probability 1000000 (fun _ p ↦ 439102 ≤ p)] at point102
  rw [raw_probability 1000000 (fun l _ ↦ 435810 ≤ l)] at line810
  rw [raw_probability 1000000 (fun _ p ↦ 439165 ≤ p)] at point165
  rw [raw_mean] at mean
  exact theorem2_raw line712 point102 line810 point165 mean

end EdenTails
end

#check EdenTails.theorem2_raw
#check EdenTails.theorem2_original
#print axioms EdenTails.ae_model
#print axioms EdenTails.raw_probability
#print axioms EdenTails.raw_mean
#print axioms EdenTails.theorem2_raw
#print axioms EdenTails.theorem2_original
