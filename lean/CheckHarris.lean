import HarrisBridge

/-! Literal checks for the new product inequality, definitions, and the
probability on the last row of Theorem 2. -/
open EdenHarris ProbabilityTheory MeasureTheory
set_option autoImplicit false
set_option maxHeartbeats 1500000

variable {Ω : Type} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

example (ι : Type) [Fintype ι] (ν : ι → Measure ℝ) [∀ i, IsProbabilityMeasure (ν i)]
    (f g : (ι → ℝ) → ℝ) (fm : Measurable f) (gm : Measurable g)
    (fo : Monotone f) (go : Monotone g)
    (fb : ∀ x, 0 ≤ f x ∧ f x ≤ 1) (gb : ∀ x, 0 ≤ g x ∧ g x ≤ 1) :
    (∫ x, f x ∂Measure.pi ν) * (∫ x, g x ∂Measure.pi ν) ≤
      ∫ x, f x * g x ∂Measure.pi ν :=
  finite_product ν f g ⟨fm,fo,fb⟩ ⟨gm,go,gb⟩

example (X : Bond → Ω → ℝ) (n : ℕ) (ω : Ω) :
    passage X (toLine n) ω =
      ⨅ p : {s : Finset Bond // ∃ y, Trail n y s}, ∑ e ∈ p.val, X e ω := rfl
example (X : Bond → Ω → ℝ) (n : ℕ) (ω : Ω) :
    passage X (toPoint n) ω =
      ⨅ p : {s : Finset Bond // Trail n 0 s}, ∑ e ∈ p.val, X e ω := rfl

example (X : Bond → Ω → ℝ) (n : ℕ) (b c : ℝ)
    (mx : ∀ i, Measurable (X i)) (ind : iIndepFun X P) (pos : ∀ i w, 0 ≤ X i w) :
    P.real {w | b ≤ passage X (toLine n) w} *
    P.real {w | c ≤ passage X (toPoint n) w} ≤
      P.real ({w | b ≤ passage X (toLine n) w} ∩ {w | c ≤ passage X (toPoint n) w}) :=
  late_harris mx ind pos ((point_nonempty n).mono (point_subset n)) (point_nonempty n) b c

example (X : Bond → Ω → ℝ) (n : ℕ) (pos : ∀ i w, 0 ≤ X i w) (w : Ω) :
    passage X (toLine n) w ≤ passage X (toPoint n) w :=
  passage_le pos (point_subset n) (point_nonempty n) w

example (X : Bond → Ω → ℝ) (mx : ∀ i, Measurable (X i)) (ind : iIndepFun X P)
    (pos : ∀ i w, 0 ≤ X i w)
    (early : P.real {w | passage X (toLine 1000000) w ≤ 384326} ≤ 17615828/1000000000000)
    (line : P.real {w | 435810 ≤ passage X (toLine 1000000) w} ≤ 1253343628/1000000000000)
    (axis : P.real {w | 439165 ≤ passage X (toPoint 1000000) w} ≤ 3660463391/1000000000000) :
    995073164971/1000000000000 ≤
      P.real {w | (384326 ≤ passage X (toLine 1000000) w ∧
                   passage X (toLine 1000000) w ≤ 435810) ∧
                  (384326 ≤ passage X (toPoint 1000000) w ∧
                   passage X (toPoint 1000000) w ≤ 439165)} := by
  have scale : (10 : ℝ)^12 = 1000000000000 := by norm_num
  rw [← scale] at early line axis ⊢
  exact EdenHarris.million mx ind pos early line axis

#check @EdenHarris.finite_product
#check @EdenHarris.late_harris
#check @EdenHarris.guarded_transfer
#check @EdenHarris.both_marginals
#check @EdenHarris.million

#print axioms EdenHarris.Test.integrable
#print axioms EdenHarris.Test.mul
#print axioms EdenHarris.Test.pull
#print axioms EdenHarris.Test.sectionAt
#print axioms EdenHarris.Test.avg
#print axioms EdenHarris.one_coordinate
#print axioms EdenHarris.Associated.prod
#print axioms EdenHarris.Associated.transport
#print axioms EdenHarris.fin_product
#print axioms EdenHarris.finite_product
#print axioms EdenHarris.test_indicator
#print axioms EdenHarris.Associated.events
#print axioms EdenHarris.finite_events
#print axioms EdenHarris.antitone_real
#print axioms EdenHarris.antitone_events
#print axioms EdenHarris.cost_bdd
#print axioms EdenHarris.passage_le
#print axioms EdenHarris.test_upper
#print axioms EdenHarris.mem_box
#print axioms EdenHarris.box_anti
#print axioms EdenHarris.late_eq
#print axioms EdenHarris.test_meas
#print axioms EdenHarris.box_meas
#print axioms EdenHarris.passage_meas
#print axioms EdenHarris.late_harris
#print axioms EdenHarris.combine
#print axioms EdenHarris.joint
#print axioms EdenHarris.arithmetic
#print axioms EdenHarris.point_subset
#print axioms EdenHarris.point_nonempty
#print axioms EdenHarris.square_joint
#print axioms EdenHarris.million
#print axioms EdenHarris.guarded_transfer
#print axioms EdenHarris.interval_of_tails
#print axioms EdenHarris.both_marginals
