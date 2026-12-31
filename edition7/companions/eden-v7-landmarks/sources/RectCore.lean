import GammaStatic
import MirrorCompare

/-! A square, its boundary of size 8L, and the rectangle formed by two touching squares. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open scoped Topology
noncomputable section
namespace EdenRect
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

def box (L : ℕ) : Finset Vertex :=
  Finset.Icc (-(L : ℤ)) L ×ˢ Finset.Icc (-(L : ℤ)) L

def boundary (L : ℕ) := box L \ box (L-1)
abbrev Exit (L : ℕ) := ↥(boundary L)

def Inside (L : ℕ) (c p : Vertex) : Prop :=
  (c.1 - L ≤ p.1 ∧ p.1 ≤ c.1 + L) ∧ c.2 - L ≤ p.2 ∧ p.2 ≤ c.2 + L

def square (L : ℕ) (c : Vertex) : Set Edge :=
  {e | Inside L c e.1 ∧ Inside L c (e.1 + if e.2 then (0,1) else (1,0))}

def far (L : ℕ) : Vertex := (2 * (L : ℤ), 0)

/-- The induced rectangle [-L,3L] × [-L,L], described by its bonds. -/
def rect (L : ℕ) := square L 0 ∪ square L (far L)
def trip (L : ℕ) : Sample → ℝ := restricted (rect L) 0 (far L)
def U (L : ℕ) := (∫ w, trip L w ∂law) / (2 * (L : ℝ))

theorem square_step (L : ℕ) (c p : Vertex) (d : Step) :
    d.edge p ∈ square L c ↔ Inside L c p ∧ Inside L c (p+d.delta) := by
  cases d <;> simp [Step.edge, Step.delta, square, Inside] <;> omega

theorem rect_bond (L : ℕ) (p : Vertex) (d : Step) :
    d.edge p ∈ rect L ↔
      (-(L : ℤ) ≤ p.1 ∧ p.1 ≤ 3 * (L : ℤ) ∧ -(L : ℤ) ≤ p.2 ∧ p.2 ≤ L) ∧
      (-(L : ℤ) ≤ (p+d.delta).1 ∧ (p+d.delta).1 ≤ 3 * (L : ℤ) ∧
        -(L : ℤ) ≤ (p+d.delta).2 ∧ (p+d.delta).2 ≤ L) := by
  cases d <;> simp only [rect, Set.mem_union, square_step, Inside, far,
    Step.delta, Prod.fst_add, Prod.snd_add, Prod.fst_zero, Prod.snd_zero] <;> omega

theorem box_mem {v : Vertex} {L : ℕ} :
    v ∈ box L ↔ (-(L : ℤ) ≤ v.1 ∧ v.1 ≤ L) ∧ -(L : ℤ) ≤ v.2 ∧ v.2 ≤ L := by
  simp [box]

theorem box_size (L : ℕ) : (box L).card = (2*L+1)^2 := by
  simp only [box,Finset.card_product,Int.card_Icc]
  rw [show ((L : ℤ)+1- -L).toNat = 2*L+1 by omega,pow_two]

theorem shell_size (L : ℕ) (h : 0 < L) : Fintype.card (Exit L) = 8*L := by
  have sub : box (L-1) ⊆ box L := fun p hp => box_mem.mpr (by
    have := box_mem.mp hp
    omega)
  rw [Fintype.card_coe, boundary, Finset.card_sdiff_of_subset sub, box_size, box_size]
  obtain ⟨m,rfl⟩ := Nat.exists_eq_succ_of_ne_zero h.ne'
  simp only [Nat.succ_sub_one]
  have : (2*m.succ+1)^2 = (2*m+1)^2 + 8*m.succ := by simp only [Nat.succ_eq_add_one]; ring
  omega

theorem exit_of_mem {L : ℕ} (hl : 0 < L) (v : Exit L) :
    v.val.1 = L ∨ v.val.1 = -(L : ℤ) ∨ v.val.2 = L ∨ v.val.2 = -(L : ℤ) := by
  have h := v.property
  simp only [boundary, Finset.mem_sdiff, box_mem] at h
  omega

theorem straight (L : ℕ) :
    Allowed (rect L) 0 (far L) (List.replicate (2*L) Step.east) := by
  have r := EdenMirror.east_allowed (A := rect L) 0 0 (2*L) (by
    intro j h k
    change Step.east.edge (j,0) ∈ rect L
    rw [rect_bond]
    simp only [Step.delta,Prod.fst_add,Prod.snd_add]
    omega)
  change Allowed (rect L) (0,0) (far L) _
  simpa [far] using r

theorem reach (L : ℕ) : ∃ ds, Allowed (rect L) 0 (far L) ds := ⟨_, straight L⟩

theorem trip_integrable (L : ℕ) : Integrable (trip L) law :=
  restricted_integrable _ _ _ (reach L)

theorem upper {L : ℕ} (hl : 0 < L) : mu ≤ U L := by
  refine (le_div_iff₀ (show 0 < 2 * (L:ℝ) by positivity)).mpr ?_
  have h := mu_le_mean (2*L)
  push_cast at h
  refine h.trans (integral_mono (point_integrable _) (trip_integrable L) (fun w => ?_))
  rw [point, axis_scale]
  simpa [far,trip] using EdenMirror.le_restricted (reach L) w

end EdenRect

#print axioms EdenRect.upper
#print axioms EdenRect.shell_size
