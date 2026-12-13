import Draft
open MeasureTheory ProbabilityTheory EdenHarris EdenRanges Filter Topology
set_option autoImplicit false
variable {Ω : Type} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {X : Bond → Ω → ℝ}

example (mx : ∀ i, Measurable (X i)) (ind : iIndepFun X P) (pos : ∀ i w, 0 ≤ X i w)
    (early : P.real {w | passage X (toLine 1000000) w ≤ 384326} ≤
      Real.exp ((13728496/10000000:ℝ)*384326-1000000*Real.log (100/59)))
    (line : ∀ b : ℝ, b ∈ ({435712,435810} : Set ℝ) →
       P.real {w | b ≤ passage X (toLine 1000000) w} ≤
         Real.exp ((6094658059602953/1000000000000:ℝ)-(14/1000:ℝ)*b))
    (point : ∀ x : ℝ, x ∈ ({439102,439165} : Set ℝ) →
       P.real {w | x ≤ passage X (toPoint 1000000) w} ≤ pointEnvelope x) :
    (995040162892/1000000000000 ≤ P.real {w | 384326 ≤ passage X (toLine 1000000) w ∧
                      passage X (toLine 1000000) w ≤ 435712} ∧
     995022872069/1000000000000 ≤ P.real {w | 384326 ≤ passage X (toPoint 1000000) w ∧
                      passage X (toPoint 1000000) w ≤ 439102}) ∧
     995073164971/1000000000000 ≤
      P.real {w | (384326 ≤ passage X (toLine 1000000) w ∧
                   passage X (toLine 1000000) w ≤ 435810) ∧
                  (384326 ≤ passage X (toPoint 1000000) w ∧
                   passage X (toPoint 1000000) w ≤ 439165)} := by
  have k : (10:ℝ)^12 = 1000000000000 := by norm_num
  rw [← k] at line ⊢
  exact EdenDraft.coverage mx ind pos early line point

example (mu : ℝ) (low : 3843339737/10000000000 ≤ mu)
    (high : mu ≤ 434953314/1000000000) :
    2299097/1000000 ≤ 1/mu ∧ 1/mu ≤ 2601904/1000000 :=
  EdenRational.speed mu low high

#check @EdenRational.interval
#check @EdenDraft.mean
#check @EdenDraft.coverage
#check @EdenDraft.previous_event
#print axioms EdenDraft.margins
#print axioms EdenDraft.mean
#print axioms EdenDraft.coverage
#print axioms EdenDraft.previous_event
