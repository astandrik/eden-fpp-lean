import RowCost

/-! No assumptions on the real tables. Reflect the inputs and compute the one-sided
scanner costs explicitly. In particular no condition on an infinite profile is needed. -/
noncomputable section
namespace EdenLower

variable {ι : Type} [AddCommGroup ι] (u : ι)

theorem weight_shift (h : Profile ι) (k : ℕ) (a : ι) (m : ℕ)
    (ht : top u h k (a+u) = top u h k a + m) :
    weight u h (6+k) (a+u) * q^m = weight u h (6+k) a := by
  rw [weight_top,weight_top,ht,zpow_add₀ (by norm_num),zpow_natCast,mul_assoc,
    ← mul_pow,show (100/59:ℝ)*q = 1 by norm_num [q],one_pow,mul_one]

theorem join_weight (h : Profile ι) (k : ℕ) (a : ι)
    (ht : top u h k a ≤ top u h k (a+u)) :
    weight u h (6+(k+1)) a = weight u h (6+k) (a+u) := by
  rw [weight_top,top_join,max_eq_right ht,weight_top]

theorem ordered_suffix (h : Profile ι) (k : ℕ) (a : ι) (m : ℕ)
    (ht : top u h k (a+u) = top u h k a + m) :
    outside (-u) h k (a+(6+k) • u) =
      min (cut k) (digit (code u h k a) 0 + m) := by
  rw [outside,lastHeight,extend_back,along_last,top_neg]
  exact last_lag u h k a m ht

theorem reverse_inj (k : ℕ)
    (inj : ∀ a : ι, Function.Injective (fun j : Fin (6+k) ↦ a + j.val • u))
    (b : ι) : Function.Injective (fun j : Fin (6+k) ↦ b + j.val • (-u)) := by
  simpa only [sub_add_cancel] using
    injective_neg u k (b-(5+k) • u) (inj _)

variable [Fintype ι]

theorem face_up (g f R : Tables) (h : Profile ι) (k : ℕ) (a : ι)
    (inj : Function.Injective (fun j : Fin (6+k) ↦ a + j.val • u))
    (m : ℕ) (ht : top u h k (a+u) = top u h k a + m)
    (he : lastHeight u h k a = top u h k (a+u)) :
    face u g f R h k a ≤ weight u h (6+k) (a+u) *
      evolve (costOf g f R) g (code u h k a) m := by
  rw [evolve_eq_overCost,← mul_assoc, weight_shift u h k a m ht]
  apply face_estimate u g f R h k a inj
  exact exterior_high u g h k a (atRim k) inj rfl (a+(6+k) • u) m (he.trans ht)

theorem face_back (g f R : Tables) (h : Profile ι) (k : ℕ) (a : ι)
    (inj : ∀ a : ι, Function.Injective (fun j : Fin (6+k) ↦ a + j.val • u))
    (m : ℕ) (ht : top u h k (a+u) = top u h k a + m) :
    face (-u) g f R h k (a+(6+k) • u) ≤
      weight u h (6+k) (a+u) *
      costOf g f R k (rev (code u h k (a+u))) (min (cut k) (digit (code u h k a) 0 + m)) := by
  have he : lastHeight (-u) h k (a+(6+k) • u) ≤ top (-u) h k (a+(6+k) • u) := by
    rw [lastHeight, extend_back, along_last, top_neg]
    have := row_le_top u h k a ⟨0,by omega⟩
    simp only [zero_smul,add_zero] at this
    omega
  have hv := face_at_most (-u) g f R h k _ (reverse_inj u k inj _) he
  rw [ordered_suffix u h k a m ht,along_last,weight_neg,code_neg] at hv
  rw [along_last]
  exact hv

theorem ordered_faces (g f R : Tables) (h : Profile ι) (k : ℕ) (a : ι)
    (inj : ∀ a : ι, Function.Injective (fun j : Fin (6+k) ↦ a + j.val • u))
    (le : top u h k a ≤ top u h k (a+u)) :
    face u g f R h k a + face (-u) g f R h k (a+(6+k) • u) ≤
    scanValue u g (costOf g f R) h k a * weight u h (6+(k+1)) a := by
  rw [scanValue,forward,if_pos le,join_weight u h k a le,mul_comm]
  rcases le.eq_or_lt with he|hl
  · have nz : gap u h k a = 0 := by simp [gap,he]
    have z : top u h k (a+u) = top u h k a + (0:ℕ) := by simp [he]
    have last : lastHeight u h k a ≤ top u h k a := by
      have ha := top_last u h k a
      rw [top_join,max_eq_left he.ge] at ha
      exact (le_max_right ..).trans_eq ha.symm
    have d : min (cut k) (digit (code u h k a) 0 + 0) = digit (code u h k a) 0 := by
      have hh := (good_code u h k a).1 ⟨0,by omega⟩
      simp only [Nat.add_zero, digit, dif_pos (show 0<6+k by omega)]
      exact min_eq_right hh
    rw [if_pos nz,lag,if_pos nz,equalCost,back_ok u h k a he,mul_add]
    refine add_le_add ?_ ?_
    · have h₁ := face_at_most u g f R h k a (inj a) last
      rw [← weight_shift u h k a 0 z,pow_zero,mul_one] at h₁
      exact h₁
    · have h₂ := face_back u g f R h k a inj 0 z
      rw [d] at h₂
      exact h₂
  · have nz : gap u h k a ≠ 0 := by unfold gap; omega
    have hx : top u h k (a+u) = top u h k a + (gap u h k a : ℤ) := by
      unfold gap; omega
    have last : lastHeight u h k a = top u h k (a+u) := by
      have ha := top_last u h k a
      rw [top_join,max_eq_right hl.le] at ha
      omega
    rw [if_neg nz,rawCost,otherCost,rev_high u h k a _ hx last,mul_add]
    exact add_le_add (face_up u g f R h k a (inj _) _ hx last)
      (face_back u g f R h k a inj _ hx)

theorem physical_any (g f R : Tables)
    (inj : ∀ k < 5, ∀ a : ι, Function.Injective (fun j : Fin (6+k) ↦ a + j.val • u)) :
    Physical u (evenTable g) (oddTable f) (evenTable R)
      (costOf (evenTable g) (oddTable f) (evenTable R)) := by
  intro h k hk a
  rcases le_or_gt (top u h k a) (top u h k (a+u)) with hl|hr
  · rw [pair_as_faces]
    exact ordered_faces u _ _ _ h k a (inj k hk) hl
  · have le : top (-u) h k (a+(6+k) • u) ≤ top (-u) h k (a+(6+k) • u + -u) := by
      rw [show a+(6+k) • u + -u = a+(5+k) • u by rw [at_end];abel,
        top_neg,along_last,top_neg]
      exact hr.le
    rw [← pair_flip u g f R h k a, pair_as_faces, ← window_flip u _ _ h k a hr]
    have q₁ := ordered_faces (-u) (evenTable g) (oddTable f) (evenTable R)
      h k (a+(6+k) • u) (reverse_inj u k (inj k hk)) le
    have eq : weight (-u) h (6+(k+1)) (a+(6+k) • u) = weight u h (6+(k+1)) a := by
      simpa only [show 5+(k+1) = 6+k by omega] using weight_neg u h (k+1) a
    rw [eq] at q₁
    exact q₁

/-- Both original deterministic window conditions hold with no table hypotheses. -/
theorem physical_mirror (g f R : Tables) :
    (∀ d : ℕ, Physical (1 : ZMod (d+13)) (evenTable g) (oddTable f) (evenTable R)
      (costOf (evenTable g) (oddTable f) (evenTable R))) ∧ Mirror (evenTable R) :=
  ⟨fun d ↦ physical_any _ g f R (injective_one d), mirror_even R⟩

end EdenLower
end
#print axioms EdenLower.face_up
#print axioms EdenLower.ordered_faces
#print axioms EdenLower.physical_any
#print axioms EdenLower.physical_mirror
