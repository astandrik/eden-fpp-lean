import Q7RawMag

/-! Magnitude of raw contacts including the two directed repair charges. -/
noncomputable section
namespace EdenQuad.Raw
open Finset Paid Clip
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 22000

theorem part_bound (i j : Row) (a b : Atm) (hi : -16 ≤ i.h ∧ i.h ≤ 0)
    (hj : -16 ≤ j.h ∧ j.h ≤ 0) (ha : short01 80 a) (hb : short01 80 b) :
    |part G join01 edge01 i j a b| ≤ 23000 := by
  apply row_bound01
  intro p h
  have hs : short01 109 (some p.2) :=
    short_mono01 (occurs01 (i := j) (by omega) (by decide) hb p h) (by decide)
  have ht : short01 109 a := short_mono01 ha (by decide)
  have v : |∑ k ∈ Ioc i.h j.h,
      (if j.owns k then inc G join01 i (rise i k) a (some p.2) else 0)| ≤ 4192 := by
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    have w : ∑ k ∈ Ioc i.h j.h,
        |if j.owns k then inc G join01 i (rise i k) a (some p.2) else 0| ≤
        ∑ _k ∈ Ioc i.h j.h, (262:ℝ) := by
      apply sum_le_sum
      intro k hk
      rw [mem_Ioc] at hk
      split
      · exact inc_bound01 i (rise i k) a _ (by omega) (by simp only [rise]; omega) ht hs
      · norm_num
    refine w.trans ?_
    rw [sum_const,nsmul_eq_mul, Int.card_Ioc]
    have hu : ((j.h-i.h).toNat:ℝ) ≤ 16 := by
      exact_mod_cast (show (j.h-i.h).toNat ≤ 16 by omega)
    linarith only [hu]
  have front : |frontPay i j| ≤ 3 := by unfold frontPay; split_ifs <;> norm_num
  have rear : |backPay i j| ≤ 2 := by unfold backPay; split_ifs <;> norm_num
  have step (m : ℕ) : |inc G join01 i ⟨i.h,m⟩ a (some p.2)| ≤ 262 :=
    inc_bound01 i ⟨i.h,m⟩ a _ (by omega) (by simp only; omega) ht hs
  have one := mul_le_mul front (step (repaired i).m) (abs_nonneg _) (show (0:ℝ) ≤ 3 by norm_num)
  have two := mul_le_mul rear (step 1) (abs_nonneg _) (show (0:ℝ) ≤ 2 by norm_num)
  rw [← abs_mul] at one two
  have charges : |vertical i j (fun k ↦ inc G join01 i k a (some p.2))| ≤
      4192+3*262+2*262 :=
    (abs_add_le _ _).trans (add_le_add ((abs_add_le _ _).trans (add_le_add v one)) two)
  refine (abs_add_le _ _).trans ?_
  rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 4)]
  linarith only [charges,edge_bound01 i a _ hi ht hs]

theorem contact_bound (d m n : ℕ) (hd : d ≤ 16) (a b : Atm)
    (ha : short01 80 a) (hb : short01 80 b) :
    |contactInt01 ⟨-(d:ℤ),m⟩ ⟨0,n⟩ a b| ≤ 46000 * cd01 := by
  have h : |contact G join01 edge01 ⟨-(d:ℤ),m⟩ ⟨0,n⟩ a b| ≤ 46000 :=
    (abs_add_le _ _).trans ((add_le_add
      (part_bound ⟨-(d:ℤ),m⟩ ⟨0,n⟩ a b (by simp only; omega) (by simp) ha hb)
      (part_bound ⟨0,n⟩ ⟨-(d:ℤ),m⟩ b a (by simp) (by simp only; omega) hb ha)).trans
      (by norm_num))
  rw [contact01_eq,abs_div,abs_of_pos cd01_pos,div_le_iff₀ cd01_pos] at h
  exact_mod_cast h

theorem raw_bound (d m n : ℕ) (x : ℤ) (s t : Fin 4) (hd : d ≤ 16) (hx : window d x)
    (k : ℕ) (hk : k < 69) : |atRow d m n x s t k| < 2^580 := by
  unfold atRow
  apply lt_of_le_of_lt (contact_bound _ _ _ hd _ _ ?_ ?_)
  · decide +kernel
  · unfold window at hx
    simp only [short01]; omega
  · simp only [short01]; omega

theorem above_sound (d m n : ℕ) (x : ℤ) (s t : Fin 4) (hd : d ≤ 16) (hx : window d x)
    (k : ℕ) (hk : k < 69) :
    contact G join01 edge01 ⟨-(d:ℤ),m⟩ ⟨0,n⟩ (some (x,s)) (some ((k:ℤ)-29,t)) ≤
      (atCap d m n x s t k:ℝ) / 2^95 := by
  rw [contact01_eq,div_le_div_iff₀ cd01_pos (by norm_num)]
  exact_mod_cast rounding_upper _ (raw_bound d m n x s t hd hx k hk)

end EdenQuad.Raw
#print axioms EdenQuad.Raw.raw_bound
#print axioms EdenQuad.Raw.above_sound
