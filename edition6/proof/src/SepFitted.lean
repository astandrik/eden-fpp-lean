import SepPad
import TriRawFit
import S6Checks

/-! No transcript is accepted in place of the equality to the concrete contact calculation. -/
noncomputable section
namespace EdenTri.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 30000000

open Finset

variable {d m n i : ℕ} {xs : List Atlas}
theorem tag_reindex {c : Fin 4} {k : ℕ} :
    Raw.tag (4*k+c.val) = c ∧ (4*k+c.val)/4 = k :=
  ⟨Fin.ext (by dsimp [Raw.tag];omega),by omega⟩

theorem boxSize (proof : Raw.Fitted d m n xs) : Size d m n := by
  intro l hl j hj
  have z : l<xs.length := proof.length.symm ▸ hl
  have r : j/4<69 := by unfold cols at hj;omega
  exact (proof.spec _ z (Raw.tag j) (j/4) r).2

theorem fits (proof : Raw.Fitted d m n xs) (h : i<xs.length) :
    Shape 0 (2^61) xs[i] (C d m n i) := by
  refine shape_of_bits (proof.bound i h) ?_
  intro c k hk
  rw [C,(tag_reindex (k:=k) (c:=c)).1,(tag_reindex (k:=k) (c:=c)).2]
  obtain ⟨a,b⟩ := proof.spec i h c k hk
  rw [a,Int.toNat_of_nonneg]
  exact neg_le_iff_add_nonneg.mp (abs_le.mp b).1

theorem marks_as (x : Atlas) (d : ℕ) (b : ℤ) : EdenSix.panel d b x = expand d b x := rfl

theorem measured {a : Four} (valid : Correct a) (proof : Raw.Fitted d m n xs)
    (h : i < xs.length) :
    Matches (EdenSix.measure a (EdenSix.panel 0 (2^61) xs[i])) (4*K*M) (project d m n i) := by
  apply match_dot valid (padded (by decide) (fits proof h)) Mp.le
  intro p _ _
  unfold extend
  split
  · simpa using Mp.le
  next k =>
    apply boxSize proof _ _ _ (col_lt (lt_of_not_ge k))
    rw [proof.length] at h
    exact h

end EdenTri.GridFee
#print axioms EdenTri.GridFee.boxSize
#print axioms EdenTri.GridFee.fits
#print axioms EdenTri.GridFee.measured
