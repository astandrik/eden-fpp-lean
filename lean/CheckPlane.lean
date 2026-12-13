import Plane
open EdenPlane
set_option autoImplicit false

-- These examples hold for all 13-residue labels, including the seam.
example (f : Frame) (v : ℤ × ℤ) (d : Dir) :
    project f (step f v d) = target (project f v) d :=
  project_step f v d

example (f : Frame) (A : Set (ℤ × ZMod 13)) (R : Set (ℤ × ℤ))
    (ok : A ⊆ project f '' R) :
    ∃ r : A → ℤ × ℤ,
      (∀ u, r u ∈ R ∧ project f (r u) = u.val) ∧
      Function.Injective (fun a : A × Dir => (r a.1, step f (r a.1) a.2)) ∧
      ∀ (u : A) (d : Dir) (g : Frame) (B : Set (ℤ × ZMod 13)),
        B ⊆ relabel f g '' (insert (target u.val d) A) →
        Near (r u) (step f (r u) d) ∧
        B ⊆ project g '' (insert (step f (r u) d) R) :=
  realization ok

#check @EdenPlane.realization
#print axioms EdenPlane.orient_twice
#print axioms EdenPlane.relabel_project
#print axioms EdenPlane.relabel_injective
#print axioms EdenPlane.neighbor
#print axioms EdenPlane.project_step
#print axioms EdenPlane.step_injective
#print axioms EdenPlane.representatives
#print axioms EdenPlane.distinct_arrows
#print axioms EdenPlane.seed
#print axioms EdenPlane.advance
#print axioms EdenPlane.lift
#print axioms EdenPlane.realization
