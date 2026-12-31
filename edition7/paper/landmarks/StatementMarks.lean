import Landmark7

/-! Literal formulation with the base law, cost, original envelope and selected
thresholds spelled out. Numerical endpoints appear only in the table part. -/
noncomputable section
namespace MarkStatement
open IndependentAxis Real MeasureTheory Filter ProbabilityTheory
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 6500000
set_option maxRecDepth 35000
local instance : IsProbabilityMeasure (expMeasure 1) := isProbabilityMeasure_expMeasure (by norm_num)

example (x y : ℤ × ℤ) : graph.Adj x y ↔ |x.1-y.1|+|x.2-y.2|=1 := Iff.rfl
example : IndependentAxis.Field = (graph.edgeSet → ℝ) := rfl
example : law = Measure.infinitePi (fun _ : graph.edgeSet ↦ expMeasure 1) := rfl
example (w : IndependentAxis.Field) (x y z : Site)
    (e : graph.Adj x y) (p : graph.Walk y z) :
    cost w (.cons e p) = cost w p + w ⟨s(y,x),e.symm⟩ := rfl
example (w : IndependentAxis.Field) (n : ℕ) :
    passage n w = sInf (Set.range fun p : graph.Walk (0,0) ((n:ℤ),0) ↦ cost w p) := rfl
example (w : IndependentAxis.Field) (n : ℕ) :
    line n w = ⨅ j : ℤ, sInf (Set.range fun p : graph.Walk (0,0) ((n:ℤ),j) ↦ cost w p) := rfl

def hit (w : IndependentAxis.Field) (t : ℝ) (v : Site) :=
  ∃ p : graph.Walk (0,0) v, cost w p ≤ t
def along (w : IndependentAxis.Field) (t : ℝ) := {n : ℕ | hit w t ((n:ℤ),0)}
def wide (w : IndependentAxis.Field) (t : ℝ) := {n : ℕ | ∃ j : ℤ, hit w t ((n:ℤ),j)}
def D (w : IndependentAxis.Field) (t : ℝ) := sSup (along w t)
def R (w : IndependentAxis.Field) (t : ℝ) := sSup (wide w t)
def endPoint (H : ℕ → ℝ) (t : ℝ) := sSup {k : ℕ | (if k=0 then (0:ℝ) else H k) ≤ t}

def a₀ (m : ℝ) (n : ℕ) :=
  let a := max m ((EdenRect.compute n:ℝ) - √(2*log (8*n)/n))
  let y := log (2*n*(n+1)/min (1/10^5:ℝ) 1) + log (8*n)
  n*a*exp (-√(2*y/(n*a)) - y/(n*a))
def b₀ (u : ℝ) (n : ℕ) :=
  let a := min u (EdenRect.compute n:ℝ)
  let M := (√(n*a) + √(log (8*n)))^2 + ((n%2:ℕ):ℝ)
  let y := log (2*n*(n+1)/min (1/10^5:ℝ) 1)
  M + √(2*M*y) + y

def a (m y : ℝ) (n : ℕ) :=
  let r := √(2*(y/n)/m)
  m*exp (-(r+r^2/2))*n

def b (u y : ℝ) (n : ℕ) :=
  let v := u*(1+√(log (8*n)/(n:ℝ)/u))^2 + ((n%2:ℕ):ℝ)/n
  let r := √(2*(y/n)/v)
  v*(1+(r+r^2/2))*n
def usual (n : ℕ) := log (2*n*(n+1)/(1/10^5:ℝ))
def extra := log ((2:ℝ)^24)
def A (s : Finset ℕ) (m : ℝ) (n : ℕ) :=
  if n ∈ s then max (a₀ m n) (a m (log (8*n)+extra) n) else a₀ m n
def B (s : Finset ℕ) (u : ℝ) (n : ℕ) :=
  if n ∈ s then min (b₀ u n) (b u extra n) else b₀ u n

def paired (L H : ℕ → ℝ) (w : IndependentAxis.Field) :=
  ∀ n : ℕ, 0<n → L n ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ H n

def conclusion (s : Finset ℕ) (m u : ℝ) :=
  Tendsto (fun n : ℕ ↦ A s m n/n) atTop (𝓝 EdenAxis.mu) ∧
  Tendsto (fun n : ℕ ↦ B s u n/n) atTop (𝓝 EdenAxis.mu) ∧
  Tendsto (fun t : ℝ ↦ (endPoint (B s u) t : ℝ)/t) atTop (𝓝 (1/EdenAxis.mu)) ∧
  Tendsto (fun t : ℝ ↦ (endPoint (A s m) t : ℝ)/t) atTop (𝓝 (1/EdenAxis.mu)) ∧
  ∃ E : Set IndependentAxis.Field, MeasurableSet E ∧ 1-(1:ℝ)/10^5 ≤ law.real E ∧ ∀ w ∈ E,
    paired (A s m) (B s u) w ∧ paired (a₀ m) (b₀ u) w ∧
    paired (fun n ↦ a m (log (8*n)+usual n) n) (fun n ↦ b u (usual n) n) w ∧
    (∀ n ∈ s, a m (log (8*n)+extra) n ≤ line n w ∧ line n w ≤ passage n w ∧
      passage n w ≤ b u extra n) ∧
    (∀ t : ℝ, ∀ n : ℕ, (n ∈ along w t ↔ passage n w ≤ t) ∧ (n ∈ wide w t ↔ line n w ≤ t)) ∧
    (∀ t : ℝ, 0 ≤ t → D w t ≤ R w t ∧ ∀ n : ℕ,
      (passage n w ≤ t → n ≤ D w t) ∧ (n ≤ R w t ↔ line n w ≤ t)) ∧
    (∀ t : ℝ, 0 ≤ t → endPoint (B s u) t ≤ D w t ∧ D w t ≤ R w t ∧ R w t ≤ endPoint (A s m) t)

theorem general {m u : ℝ} (hp : 0 < m) (lo : m ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ u)
    (s : Finset ℕ) (hs : ∀ n ∈ s, 0<n) (hc : s.card ≤ 41) : conclusion s m u :=
  Scheduled7.forty_one hp lo hi s hs hc

theorem standalone (s : Finset ℕ) (hs : ∀ n ∈ s, 0<n) (hc : s.card ≤ 41) :
    conclusion s (log 2 / 20) 1 :=
  Scheduled7.without_inputs s hs hc

def table (w : IndependentAxis.Field) : Prop :=
  (263 ≤ line 1000 w ∧ line 1000 w ≤ passage 1000 w ∧ passage 1000 w ≤ 690) ∧
  (3545 ≤ line 10000 w ∧ line 10000 w ≤ passage 10000 w ∧ passage 10000 w ≤ 4933) ∧
  (38611 ≤ line 100000 w ∧ line 100000 w ≤ passage 100000 w ∧ passage 100000 w ≤ 43573) ∧
  (396579 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 417489) ∧
  (4000188 ≤ line 10000000 w ∧ line 10000000 w ≤ passage 10000000 w ∧ passage 10000000 w ≤ 4115452) ∧
  (40114550 ≤ line 100000000 w ∧ line 100000000 w ≤ passage 100000000 w ∧ passage 100000000 w ≤ 40959676) ∧
  (1594 ≤ D w 1000 ∧ D w 1000 ≤ R w 1000 ∧ R w 1000 ≤ 3126) ∧
  (21440 ≤ D w 10000 ∧ D w 10000 ≤ R w 10000 ∧ R w 10000 ≤ 26857) ∧
  (234452 ≤ D w 100000 ∧ D w 100000 ≤ R w 100000 ∧ R w 100000 ≤ 255239) ∧
  (2413028 ≤ D w 1000000 ∧ D w 1000000 ≤ R w 1000000 ∧ R w 1000000 ≤ 2509916) ∧
  (24358762 ≤ D w 10000000 ∧ D w 10000000 ≤ R w 10000000 ∧ R w 10000000 ≤ 24961367) ∧
  (244341664 ≤ D w 100000000 ∧ D w 100000000 ≤ R w 100000000 ∧ R w 100000000 ≤ 249164393)

theorem at_rates (hl : 40169171120966/10^14 ≤ EdenAxis.mu)
    (hh : EdenAxis.mu ≤ 10^17/244709069338783178) :
    1-1/10^5 ≤ law.real {w | table w} :=
  Scheduled7.readings hl hh

#check general
#check standalone
#check at_rates
#print axioms general
#print axioms standalone
#print axioms at_rates
end MarkStatement
