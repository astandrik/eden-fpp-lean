import Ranges
import HarrisBridge

/-! The two probability rows and the simultaneous row follow from the
analytic envelopes, with the exponential rounding performed in Lean. -/
open EdenHarris EdenRanges MeasureTheory ProbabilityTheory

namespace EdenDraft
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 1800000

/-- The scan and sign tests are inputs from the two integer checkers.
This confirms the cleared tail arithmetic at lag 13 and the positivity margin. -/
theorem margins :
    (-5142185:ℤ)*100^13 + 2*211336*59^14 =
      -511600729062624591451894339882608 ∧
    (-5142185:ℤ)*100^13 + 2*211336*59^14 < 0 ∧
    (6:ℤ)*3174609244 - 7*1000000015 - 8*99999998 - 9*48000002 - 10*211336 =
      10813541997 ∧ (-529:ℤ) < 0 ∧ (-2241:ℤ) < 0 ∧ (0:ℤ) < 1032 := by norm_num

/-- The startup, subadditivity and entropy comparisons are supplied separately.
The two log bounds and the log penalty are explicit arithmetic inputs. -/
theorem mean {mu E : ℝ} (low : 3843339737/10^10 ≤ mu)
    (subadd : 1000000 * mu ≤ E)
    (denom : 5425256645064593/10^18 ≤ Real.log (1+544/100000))
    (kernel : Real.log (1+571900*(544/100000)*(535262/10^6)) ≤ 7418344601410366/10^15)
    (loss : Real.log (100000/99957) ≤ 430092476511/10^15)
    (moment : E * Real.log (1+544/100000) ≤
      (544/100000)*(4773376/10^6+2*(21747702/100)) +
      Real.log (1+571900*(544/100000)*(535262/10^6)) + 2*Real.log (100000/99957)) :
    3843339737/10^4 ≤ E ∧ E ≤ 437508362247/10^6 := by
  have hn : 0 ≤ E := by linarith only [low,subadd]
  have hm := mul_le_mul_of_nonneg_left denom hn
  constructor
  · linarith only [low,subadd]
  · linarith only [hm,kernel,loss,moment]

variable {Ω : Type} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {X : Bond → Ω → ℝ}

theorem coverage (mx : ∀ i, Measurable (X i)) (ind : iIndepFun X P) (pos : ∀ i w, 0 ≤ X i w)
    (early : P.real {w | passage X (toLine 1000000) w ≤ 384326} ≤
      Real.exp ((13728496/10000000:ℝ)*384326-1000000*Real.log (100/59)))
    (line : ∀ b : ℝ, b ∈ ({435712,435810} : Set ℝ) →
       P.real {w | b ≤ passage X (toLine 1000000) w} ≤
         Real.exp ((6094658059602953/10^12:ℝ)-(14/1000:ℝ)*b))
    (point : ∀ x : ℝ, x ∈ ({439102,439165} : Set ℝ) →
       P.real {w | x ≤ passage X (toPoint 1000000) w} ≤ pointEnvelope x) :
    (995040162892/10^12 ≤ P.real {w | 384326 ≤ passage X (toLine 1000000) w ∧
                      passage X (toLine 1000000) w ≤ 435712} ∧
     995022872069/10^12 ≤ P.real {w | 384326 ≤ passage X (toPoint 1000000) w ∧
                      passage X (toPoint 1000000) w ≤ 439102}) ∧
     995073164971/10^12 ≤
      P.real {w | (384326 ≤ passage X (toLine 1000000) w ∧
                   passage X (toLine 1000000) w ≤ 435810) ∧
                  (384326 ≤ passage X (toPoint 1000000) w ∧
                   passage X (toPoint 1000000) w ≤ 439165)} := by
  have e := early.trans early_numerical
  exact ⟨both_marginals pos e ((line 435712 (by simp)).trans late_numerical)
        ((point 439102 (by simp)).trans point_102),
    EdenHarris.million mx ind pos e ((line 435810 (by simp)).trans late_joint)
        ((point 439165 (by simp)).trans point_165)⟩

/-- Direct comparison at the former thresholds. At 12 decimal places the
union bound suffices for this particular comparison. -/
theorem previous_event (pos : ∀ i w, 0 ≤ X i w)
    (early : P.real {w | passage X (toLine 1000000) w ≤ 384327} ≤
      Real.exp ((13728496/10000000:ℝ)*384327-1000000*Real.log (100/59)))
    (line : P.real {w | 436800 ≤ passage X (toLine 1000000) w} ≤
      Real.exp ((6094658059602953/10^12:ℝ)-(14/1000:ℝ)*436800))
    (point : P.real {w | 440165 ≤ passage X (toPoint 1000000) w} ≤ pointEnvelope 440165) :
    999899983576/10^12 ≤
    P.real {w | (384327 ≤ passage X (toLine 1000000) w ∧
                 passage X (toLine 1000000) w ≤ 436800) ∧
                (384327 ≤ passage X (toPoint 1000000) w ∧
                 passage X (toPoint 1000000) w ≤ 440165)} := by
  let L := passage X (toLine 1000000)
  let T := passage X (toPoint 1000000)
  let A := {w | L w ≤ 384327}
  let B := {w | 436800 ≤ L w}
  let C := {w | 440165 ≤ T w}
  let G := {w | (384327 ≤ L w ∧ L w ≤ 436800) ∧ (384327 ≤ T w ∧ T w ≤ 440165)}
  have sub : Set.univ ⊆ ((A ∪ B) ∪ C) ∪ G := by
    intro w _
    by_cases h : L w ≤ 384327
    · exact Or.inl (Or.inl (Or.inl h))
    by_cases k : 436800 ≤ L w
    · exact Or.inl (Or.inl (Or.inr k))
    by_cases q : 440165 ≤ T w
    · exact Or.inl (Or.inr q)
    have hw : L w ≤ T w := passage_le pos (point_subset _) (point_nonempty _) w
    have a := (lt_of_not_ge h).le
    exact Or.inr ⟨⟨a,le_of_not_ge k⟩,a.trans hw,le_of_not_ge q⟩
  have top : P.real Set.univ = 1 := by simp [Measure.real]
  have total : P.real Set.univ ≤ P.real ((A ∪ B) ∪ C) + P.real G :=
    (measureReal_mono sub).trans (measureReal_union_le _ _)
  have ea : P.real A ≤ 69522288/10^12 := early.trans old_early
  have eb : P.real B ≤ 1199/10^12 := line.trans late_old
  have ec : P.real C ≤ 30492937/10^12 := point.trans point_previous
  change 999899983576/10^12 ≤ P.real G
  linarith only [ea,eb,ec,top,total,measureReal_union_le (μ:=P) A B,
    measureReal_union_le (μ:=P) (A ∪ B) C]

end
end EdenDraft
