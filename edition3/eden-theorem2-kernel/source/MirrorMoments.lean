import MirrorCompare
import GammaStatic

/-! Moment inequalities on each region. The toll vector is deterministic. -/
open OAI.PlanarFPP EdenAxis EdenGammaPaths
noncomputable section
namespace EdenMirror

theorem L_moments (m H : ℕ) (i : I H) : Moments (L m H i) :=
  restricted_moments _ _ _ (reach_left m _)

theorem R_moments (m H : ℕ) (j : I H) : Moments (R m H j) := by
  rw [R_eq]
  exact restricted_moments _ _ _ (reach_right m _)

theorem C_moments (m H : ℕ) (i j : I H) : Moments (C m H i j) :=
  restricted_moments _ _ _ (reach_strip m _ _)

theorem B_moments (m H : ℕ) (i : I H) : Moments (B m H i) :=
  restricted_moments _ _ _ (reach_tail m _)

theorem L_toll_moments (m H : ℕ) (b : I H → ℝ) (hb : ∀ i, 0 ≤ b i) :
    Moments (fun w => ⨅ i, L m H i w + b i) :=
  best_moments (fun _ => left m) (fun _ => 0) (fun i => (m,ht H i)) b
    (fun _ => reach_left m _) hb

theorem R_toll_moments (m H : ℕ) (b : I H → ℝ) (hb : ∀ i, 0 ≤ b i) :
    Moments (fun w => ⨅ i, R m H i w + b i) := by
  simp_rw [R_eq]
  exact best_moments (fun _ => right m) (fun _ => ((↑(2*m+6) : ℤ),0))
    (fun i => ((m : ℤ)+6,ht H i)) b (fun _ => reach_right m _) hb

theorem U_moments (m H : ℕ) : Moments (U m H) := by
  change Moments (fun w => ⨅ i, L m H i w)
  simpa only [add_zero] using L_toll_moments m H (fun _ => 0) (fun _ => le_rfl)

theorem L_nonneg (m H : ℕ) (i : I H) (w : Sample) : 0 ≤ L m H i w :=
  restricted_nonneg (reach_left m _) w

theorem R_nonneg (m H : ℕ) (i : I H) (w : Sample) : 0 ≤ R m H i w :=
  L_nonneg m H i _

theorem C_nonneg (m H : ℕ) (i j : I H) (w : Sample) : 0 ≤ C m H i j w :=
  restricted_nonneg (reach_strip m _ _) w

theorem B_nonneg (m H : ℕ) (i : I H) (w : Sample) : 0 ≤ B m H i w :=
  restricted_nonneg (reach_tail m _) w

theorem U_nonneg (m H : ℕ) (w : Sample) : 0 ≤ U m H w :=
  le_ciInf fun i => L_nonneg m H i w

end EdenMirror
