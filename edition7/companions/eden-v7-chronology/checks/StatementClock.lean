import Chronology7

/-! Literal check on the product field with thresholds expanded, independent
of the definitions in the proof and of the two rate certificates. -/
noncomputable section
namespace ClockStatement
open Filter MeasureTheory ProbabilityTheory Real IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 35000

example (x y : ℤ × ℤ) : graph.Adj x y ↔ |x.1-y.1|+|x.2-y.2|=1 := Iff.rfl
example : IndependentAxis.Field = (graph.edgeSet → ℝ) := rfl
local instance : IsProbabilityMeasure (expMeasure 1) := isProbabilityMeasure_expMeasure (by norm_num)
example : law = Measure.infinitePi (fun _ : graph.edgeSet ↦ expMeasure 1) := rfl
example (w : IndependentAxis.Field) (x y z : Site)
    (e : graph.Adj x y) (p : graph.Walk y z) :
    cost w (.cons e p) = cost w p + w ⟨s(y,x),e.symm⟩ := rfl
example (w : IndependentAxis.Field) (n : ℕ) :
    passage n w = sInf (Set.range fun p : graph.Walk (0,0) ((n:ℤ),0) ↦ cost w p) := rfl
example (w : IndependentAxis.Field) (n : ℕ) :
    line n w = ⨅ j : ℤ, sInf (Set.range fun p : graph.Walk (0,0) ((n:ℤ),j) ↦ cost w p) := rfl

def lo (n : ℕ) : ℝ :=
  max (log 2 / 20) ((EdenRect.compute n : ℝ)-√(2*log (8*n)/n))
def hi (n : ℕ) : ℝ := min 1 (EdenRect.compute n : ℝ)
def y (δ : ℝ) (n : ℕ) := log (2*n*(n+1)/min δ 1)
def x (δ : ℝ) (n : ℕ) := y δ n + log (8*n)
def M (n : ℕ) : ℝ :=
  (√(n*hi n)+√(log (8*n)))^2 + ((n%2:ℕ):ℝ)
def A (δ : ℝ) (n : ℕ) : ℝ :=
  n*lo n*exp (-√(2*x δ n/(n*lo n))-x δ n/(n*lo n))
def B (δ : ℝ) (n : ℕ) : ℝ := M n+√(2*M n*y δ n)+y δ n
def reached (w : IndependentAxis.Field) (t : ℝ) (v : Site) : Prop :=
  ∃ p : graph.Walk (0,0) v, cost w p ≤ t

def onAxis (w : IndependentAxis.Field) (t : ℝ) : Set ℕ :=
  {k | reached w t ((k:ℤ),0)}

def whole (w : IndependentAxis.Field) (t : ℝ) : Set ℕ :=
  {k | ∃ y : ℤ, reached w t ((k:ℤ),y)}

def D (w : IndependentAxis.Field) (t : ℝ) : ℕ := sSup (onAxis w t)
def R (w : IndependentAxis.Field) (t : ℝ) : ℕ := sSup (whole w t)
def lastIndex (F : ℕ → ℝ) (t : ℝ) : ℕ :=
  sSup {k : ℕ | (if k = 0 then (0:ℝ) else F k) ≤ t}

def closedBall (w : IndependentAxis.Field) (t : ℝ) : Set Site :=
  {v | sInf (Set.range fun p : graph.Walk (0,0) v ↦ cost w p) ≤ t}

theorem sameBall : closedBall = V7Front.ball := by
  funext w t
  ext v
  have h : (fun p : graph.Walk (0,0) v ↦ cost w p) =
           (fun p : graph.Walk (0,0) v ↦ OAI.CompanionFPP.pathCost (G:=graph) w p) :=
    funext (fun p ↦ cost_eq w p)
  change sInf (Set.range fun p : graph.Walk (0,0) v ↦ cost w p) ≤ t ↔ _
  rw [h]
  rfl

def requirement : Prop :=
  ∃! m : ℝ, 0 < m ∧
    m = sInf (Set.range fun k : ℕ ↦
       (∫ w, passage (k+1) w ∂law) / ((k:ℝ)+1)) ∧
    (∀ᵐ w ∂law, StrictMono (fun k ↦ line k w) ∧
      (∀ s : ℝ, (closedBall w s).Finite) ∧
      Tendsto (fun k : ℕ ↦ line k w / k) atTop (𝓝 m) ∧
      Tendsto (fun k : ℕ ↦ passage k w / k) atTop (𝓝 m) ∧
      Tendsto (fun s : ℝ ↦ (D w s : ℝ)/s) atTop (𝓝 (1/m)) ∧
      Tendsto (fun s : ℝ ↦ (R w s : ℝ)/s) atTop (𝓝 (1/m))) ∧
    ∀ d : ℝ, 0 < d → d ≤ 1 →
      Tendsto (fun k : ℕ ↦ A d k / k) atTop (𝓝 m) ∧
      Tendsto (fun k : ℕ ↦ B d k / k) atTop (𝓝 m) ∧
      Tendsto (fun s : ℝ ↦ (lastIndex (B d) s : ℝ)/s) atTop (𝓝 (1/m)) ∧
      Tendsto (fun s : ℝ ↦ (lastIndex (A d) s : ℝ)/s) atTop (𝓝 (1/m)) ∧
      ∃ G : Set IndependentAxis.Field, MeasurableSet G ∧ 1-d ≤ law.real G ∧ ∀ w ∈ G,
        (∀ k : ℕ, 0 < k → A d k ≤ line k w ∧ line k w ≤ passage k w ∧ passage k w ≤ B d k) ∧
        (∀ s : ℝ, 0 ≤ s →
          lastIndex (B d) s ≤ D w s ∧ D w s ≤ R w s ∧ R w s ≤ lastIndex (A d) s ∧
          ∀ k : ℕ, (reached w s ((k:ℤ),0) ↔ passage k w ≤ s) ∧
            ((∃ y : ℤ, reached w s ((k:ℤ),y)) ↔ line k w ≤ s) ∧
            (k ≤ R w s ↔ line k w ≤ s))

theorem audited : requirement := by
  unfold requirement
  rw [sameBall]
  exact V7Front.complete

#print axioms ClockStatement.audited
end ClockStatement
