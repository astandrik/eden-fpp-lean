import MarkClock7

/-! An integer or rational witness for an individual window. The exact
exponential parameter is the same for all the marked observations. -/
noncomputable section
namespace Scheduled7
open EdenDistance Real MeasureTheory IndependentAxis V7Front
open V7Anytime (lowerRate upperRate over dominates)
open EdenFitted.Rate (odd3)
set_option autoImplicit false
set_option maxRecDepth 38000
set_option maxHeartbeats 5200000

def onTime (n : ℕ) (a b : ℝ) (w : IndependentAxis.Field) : Prop :=
  a ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ b

def atTime (t : ℝ) (p q : ℕ) (w : IndependentAxis.Field) : Prop :=
  p ≤ extent (axis w) t ∧ extent (axis w) t ≤ extent (front w) t ∧ extent (front w) t ≤ q

def validRow (n : ℕ) (a b : ℝ) :=
  a ≤ earlyMark lowerRate n ∧ lateMark upperRate n ≤ b

def conditions (n k : ℕ) (p t r a b : ℝ) :=
  let X := (8:ℝ)*n
  let Z := (24:ℝ)*(6931471808/10^10)
  let M := (p+t)^2+((n%2:ℕ):ℝ)
  0<n ∧ X ≤ 2^k ∧ 0≤p ∧ 0≤t ∧ 0≤r ∧
  (n:ℝ)*upperRate ≤ p^2 ∧ over X k ≤ t^2 ∧
  2*(over X k+Z) ≤ (n:ℝ)*lowerRate*r^2 ∧
  (0<a ∧ a ≤ (n:ℝ)*lowerRate ∧ bend r ≤ odd3 ((n:ℝ)*lowerRate/a-1)) ∧
  M+Z ≤ b ∧ 2*M*Z ≤ (b-M-Z)^2

theorem verify {n k : ℕ} {p t r a b : ℝ} (h : conditions n k p t r a b) : validRow n a b := by
  unfold conditions at h
  dsimp only at h
  obtain ⟨hn,hk,hp,ht,hr,hp2,ht2,hr2,ha,hb,hb2⟩ := h
  have v := dominates (by positivity) hk
  constructor
  · apply V7Anytime.bottom hn (by norm_num [lowerRate]) hr _ (Or.inr ha)
    exact (mul_le_mul_of_nonneg_left (add_le_add v z_le) (by norm_num : (0:ℝ)≤2)).trans hr2
  · exact V7Anytime.top hn (by norm_num [upperRate]) z_pos hp ht hp2 (v.trans ht2) z_le hb hb2

theorem observed {w : IndependentAxis.Field} {s : Finset ℕ} {n : ℕ} {a b : ℝ}
    (h : w ∈ marks lowerRate upperRate s) (hn : n ∈ s) (c : validRow n a b) :
    onTime n a b w := by
  obtain ⟨l,m,r⟩ := h n hn
  exact ⟨c.1.trans l,m,r.trans c.2⟩

theorem located {w : IndependentAxis.Field} {s : Finset ℕ} {p q : ℕ} {a b c d t : ℝ}
    (h : w ∈ marks lowerRate upperRate s) (g : Grid w)
    (hp : p ∈ s) (hq : q+1 ∈ s) (u : validRow p a b) (v : validRow (q+1) c d)
    (ht : 0≤t) (yes : b ≤ t) (no : t < c) : atTime t p q w := by
  obtain ⟨h1,h2⟩ := g t ht
  refine ⟨(h2 p).1 ((observed h hp u).2.2.trans yes),h1,Nat.le_of_lt_succ ?_⟩
  apply lt_of_not_ge
  intro bad
  exact (no.trans_le (observed h hq v).1).not_ge ((h2 _).2.mp bad)

#print axioms verify
#print axioms observed
#print axioms located
end Scheduled7
