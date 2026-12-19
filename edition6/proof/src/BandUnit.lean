import BandDetour

/-! The finite recursion on the three paths is coupled to the original physical edge field by restriction. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open scoped Topology
noncomputable section
namespace EdenBands
open Real EdenRect EdenMirror Finset
set_option autoImplicit false
set_option maxHeartbeats 4200000
set_option maxRecDepth 16000
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

namespace Local
open EdenRace
variable {A : Finset Node}
def mean (A : Finset Node) :=
  ∫ w, mesh.time (↑A) w ∂EdenTensor.law Bond

theorem finish (hit : 1 ∈ A) : mean A = 0 := by
  have p : mesh.route (↑A) ∅ := ⟨1,hit,.target rfl⟩
  have he (w : Bond → ℝ) : mesh.time (↑A) w = 0 :=
    le_antisymm (by simpa [price] using EdenRace.Graph.time_le w p)
      (EdenRace.Graph.time_nonneg ⟨_,p⟩ w)
  simp [mean,he]

theorem equation (orig : 0 ∈ A) (miss : 1 ∉ A) :
    mean A = (1 + ∑ e ∈ active A, mean (next A e)) / (active A).card := by
  have start := exists_route orig
  have ok (e : Bond) : ∃ p, mesh.route (↑(next A e)) p :=
    exists_route (mem_insert_of_mem orig)
  exact average_step _ (active0 orig miss) (mesh.time ↑A)
    (fun e ↦ mesh.time (↑(next A e))) (EdenRace.Graph.time_meas ..)
    (time_int start) (EdenRace.Graph.time_nonneg start)
    (fun e _ ↦ time_int (ok e)) (fun e _ ↦ EdenRace.Graph.time_nonneg (ok e))
    (fun e he _ ht w hw ↦ EdenRace.Graph.shift_time (front miss) start (ok e)
      he (change he) ht w hw)

theorem recursion (n : ℕ) (orig : 0∈A) (fuel : 6 ≤ A.card+n) :
    (exactCost n A:ℝ) = mean A := by
  induction n generalizing A with
  | zero =>
    have eq : A=univ := eq_of_subset_of_card_le (subset_univ A) (by simpa [Node] using fuel)
    subst A
    simp [exactCost,finish (mem_univ (1:Node))]
  | succ n ih =>
    by_cases hit : 1∈A
    · simp [exactCost,hit,finish hit]
    rw [exactCost,if_neg hit,equation orig hit]
    push_cast
    congr 2
    apply sum_congr rfl
    intro e he
    have g := greater he
    exact ih (mem_insert_of_mem orig) (by omega)

theorem path {p : Finset Bond} {x : Node} (h : mesh.Reach p x) :
    ∃ ds, Allowed Set.univ (pos x) (1,0) ds ∧
      ∀ e ∈ bonds (pos x) ds, e ∈ p.image edge := by
  induction h with
  | @target v h =>
    have h1 : v = 1 := h
    subst v
    exact ⟨[],⟨by rw [displacement_nil,add_zero];rfl,by simp⟩,by simp [bonds]⟩
  | @step i v y hi a _ ih =>
    obtain ⟨rfl,rfl⟩ := (show source i = v ∧ dest i = y from a)
    obtain ⟨ds,hs,sub⟩ := ih
    refine ⟨dir i :: ds,⟨by rw [displacement_cons,← add_assoc,directed]; exact hs.1,by simp⟩,?_⟩
    intro e he
    rw [bonds,directed] at he
    rcases List.mem_cons.mp he with rfl|he
    · exact mem_image.mpr ⟨i,hi,rfl⟩
    exact sub _ he

theorem cost_bound (w : Sample) :
    fare (0,0) (1,0) w ≤ mesh.time (↑({0} : Finset Node)) (EdenRace.read edge w) := by
  apply EdenRace.Graph.le_time (exists_route (mem_singleton_self _))
  rintro p ⟨v,hv,hr⟩
  simp only [Finset.mem_coe,Finset.mem_singleton] at hv
  subst v
  obtain ⟨ds,hd,sub⟩ := path hr
  obtain ⟨es,he,hn,partial',_⟩ := simplify_route hd
  have hp : (bonds (pos 0) es).toFinset ⊆ p.image edge :=
    fun e a ↦ sub e (partial'.subset (List.mem_toFinset.mp a))
  refine (restricted_le_cost he w).trans ?_
  rw [pathCost_finset hn]
  have h := sum_le_sum_of_subset_of_nonneg (f := weights w) hp (fun e _ _ ↦ le_max_left _ _)
  rw [sum_image injective.injOn] at h
  exact h

theorem unit_price : (∫ w, fare (0,0) (1,0) w ∂law) ≤ 65/81 := by
  have r := exists_route (A:={0}) (mem_singleton_self 0)
  have y := time_int r
  have pin := read_integral (index:=edge) injective (mesh.time_meas (↑({0} : Finset Node)))
  have mp : MeasurePreserving (EdenRace.read edge) law (EdenTensor.law Bond) :=
    ⟨read_meas edge,read_law injective⟩
  have hi : Integrable (fun w ↦ mesh.time (↑({0} : Finset Node)) (EdenRace.read edge w)) law :=
    (mp.integrable_comp y.aestronglyMeasurable).mpr y
  have a := integral_mono (integ _ _) hi cost_bound
  rw [pin] at a
  have c := recursion 5 (A:={0}) (mem_singleton_self 0) (by decide +kernel)
  rw [answer] at c
  push_cast at c
  exact a.trans_eq c.symm
end Local

end EdenBands
#print axioms EdenBands.Local.recursion
#print axioms EdenBands.Local.cost_bound
#print axioms EdenBands.Local.unit_price
