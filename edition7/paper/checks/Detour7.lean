import FrontRate7

/-! A strictly positive deterministic edge field with a backward step
in the sequence of axial passage times. -/
noncomputable section
namespace V7Front.Test
open IndependentAxis
open scoped Classical
set_option autoImplicit false
set_option maxHeartbeats 5000000

def pivot : Site := (1,0)
def weights : IndependentAxis.Field := fun e ↦ if pivot ∈ e.val then 5 else 1

theorem positive (e : graph.edgeSet) : 0 < weights e := by
  unfold weights
  split <;> norm_num

theorem nonnegative {a b : Site} (p : graph.Walk a b) : 0 ≤ cost weights p := by
  induction p with
  | nil => exact le_rfl
  | cons _ _ ih =>
    rw [cost]
    exact add_nonneg ih (positive _).le

theorem incident {a b : Site} (p : graph.Walk a b)
    (start : a ≠ pivot) (finish : b = pivot) : 5 ≤ cost weights p := by
  induction p with
  | nil => exact False.elim (start finish)
  | @cons x y z h p ih =>
    rw [cost]
    by_cases atEnd : y = pivot
    · have w : weights ⟨s(y,x), h.symm⟩ = 5 := by simp [weights,atEnd]
      rw [w]
      exact le_add_of_nonneg_left (nonnegative _)
    exact le_add_of_le_of_nonneg (ih atEnd finish) (positive _).le

def around : graph.Walk (0,0) (2,0) :=
  let a : graph.Adj (0,0) (0,1) := by norm_num [graph]
  let b : graph.Adj (0,1) (1,1) := by norm_num [graph]
  let c : graph.Adj (1,1) (2,1) := by norm_num [graph]
  let d : graph.Adj (2,1) (2,0) := by norm_num [graph]
  .cons a (.cons b (.cons c (.cons d .nil)))

theorem price : cost weights around = 4 := by
  norm_num [around,cost,weights,pivot]

theorem first : 5 ≤ passage 1 weights := by
  have h : graph.Adj (0,0) (1,0) := by norm_num [graph]
  let q : graph.Walk (0,0) (1,0) := .cons h .nil
  change 5 ≤ sInf (Set.range fun p : graph.Walk (0,0) (1,0) ↦ cost weights p)
  apply le_csInf
  · exact ⟨_,q,rfl⟩
  rintro _ ⟨p,rfl⟩
  exact incident p (by decide) rfl

theorem second : passage 2 weights ≤ 4 := by
  change sInf (Set.range fun p : graph.Walk (0,0) (2,0) ↦ cost weights p) ≤ 4
  apply le_trans _ price.le
  apply csInf_le _ (Set.mem_range_self around)
  refine ⟨0,?_⟩
  rintro _ ⟨p,rfl⟩
  exact nonnegative p

theorem no_monotonicity :
    (∀ e, 0 < weights e) ∧ passage 2 weights < passage 1 weights :=
  ⟨positive,second.trans_lt ((by norm_num : (4:ℝ)<5).trans_le first)⟩

end V7Front.Test
#print axioms V7Front.Test.price
#print axioms V7Front.Test.first
#print axioms V7Front.Test.second
#print axioms V7Front.Test.no_monotonicity
