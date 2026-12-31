import Detour7
import Cross7

/-! A hole on the positive axis with probability exceeding 10^-5.
The finite restrictions involve eight distinct unordered edges. -/
noncomputable section
namespace V7Hole
open IndependentAxis MeasureTheory ProbabilityTheory Set Real
open V7Front V7Front.Test
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 22000

abbrev Edge := graph.edgeSet

def edge (a b : Site) (h : graph.Adj a b) : Edge := ⟨s(a,b),h⟩
def s0 := edge (1,0) (0,0) (by norm_num [graph])
def s1 := edge (1,0) (1,1) (by norm_num [graph])
def s2 := edge (1,0) (2,0) (by norm_num [graph])
def s3 := edge (1,0) (1,-1) (by norm_num [graph])
def f0 := edge (0,1) (0,0) (by norm_num [graph])
def f1 := edge (1,1) (0,1) (by norm_num [graph])
def f2 := edge (2,1) (1,1) (by norm_num [graph])
def f3 := edge (2,0) (2,1) (by norm_num [graph])

def slow : Finset Edge := {s0,s1,s2,s3}
def fast : Finset Edge := {f0,f1,f2,f3}

theorem counts : slow.card = 4 ∧ fast.card = 4 ∧ Disjoint slow fast := by decide

theorem enters (v : Site) (h : graph.Adj pivot v) : edge pivot v h ∈ slow := by
  obtain ⟨x,y⟩ := v
  have d : |(1:ℤ) - x| + |(0:ℤ) - y| = 1 := h
  rw [abs_eq_max_neg,abs_eq_max_neg] at d
  have cases : (x=0 ∧ y=0) ∨ (x=1 ∧ y=1) ∨ (x=2 ∧ y=0) ∨ (x=1 ∧ y= -1) := by omega
  rcases cases with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;>
    simp only [slow,Finset.mem_insert,Finset.mem_singleton] <;> first
    | exact Or.inl rfl
    | exact Or.inr (Or.inl rfl)
    | exact Or.inr (Or.inr (Or.inl rfl))
    | exact Or.inr (Or.inr (Or.inr rfl))

def priceSet (e : Edge) : Set ℝ := if e ∈ slow then Ioi 1 else Iic (1/4)
def trap : Set IndependentAxis.Field := Set.pi (↑(slow ∪ fast) : Set Edge) priceSet

theorem use_slow {w : IndependentAxis.Field} (h : w ∈ trap)
    (e : Edge) (hmem : e ∈ slow) : 1 < w e := by
  have a : w e ∈ priceSet e := h e (Finset.mem_union.mpr (Or.inl hmem))
  simpa only [priceSet,if_pos hmem,mem_Ioi] using a

theorem use_fast {w : IndependentAxis.Field} (h : w ∈ trap)
    (e : Edge) (hmem : e ∈ fast) : w e ≤ 1/4 := by
  have a : w e ∈ priceSet e := h e (Finset.mem_union.mpr (Or.inr hmem))
  have b : e ∉ slow := fun he ↦ Finset.disjoint_left.mp counts.2.2 he hmem
  simpa only [priceSet,if_neg b,mem_Iic] using a

theorem around_fast {w : IndependentAxis.Field} (h : w ∈ trap) : cost w around ≤ 1 := by
  have a := use_fast h f0 (by simp [fast])
  have b := use_fast h f1 (by simp [fast])
  have c := use_fast h f2 (by simp [fast])
  have d := use_fast h f3 (by simp [fast])
  change 0 + w f3 + w f2 + w f1 + w f0 ≤ 1
  linarith only [a,b,c,d]

theorem cannot_enter {w : IndependentAxis.Field} (h : w ∈ trap) (hw : ∀ e, 0 < w e)
    {a b : Site} (p : graph.Walk a b) (ha : a ≠ pivot) (hb : b = pivot) : 1 < cost w p := by
  induction p with
  | nil => exact False.elim (ha hb)
  | @cons x y z e p ih =>
    rw [cost]
    by_cases he : y = pivot
    · subst y
      exact (use_slow h _ (enters x e.symm)).trans_le (le_add_of_nonneg_left (positive_cost hw p))
    · exact lt_add_of_lt_of_nonneg (ih he hb) (hw _).le

theorem gap : ∀ᵐ w ∂law, w ∈ trap → passage 2 w ≤ 1 ∧ 1 < passage 1 w := by
  filter_upwards [IndependentAxis.positive,IndependentAxis.attained,V7Front.feasible]
    with w hw hg hf
  intro h
  obtain ⟨p,_,eq⟩ := hg 1
  have ax : 2 ∈ axis w 1 := ⟨around,around_fast h⟩
  exact ⟨(hf 1 2).1.mp ax,(cannot_enter h hw p (by decide) rfl).trans_eq eq⟩

end V7Hole
#print axioms V7Hole.counts
#print axioms V7Hole.enters
#print axioms V7Hole.around_fast
#print axioms V7Hole.cannot_enter
#print axioms V7Hole.gap
