import QRate

/-! Six-level comparison. Reuses all single-window jump, packing and reversal
lemmas from our original library. All conditional rates below are test. -/
noncomputable section
namespace Quinn
open EdenLower
set_option maxHeartbeats 1500000

def chargeIn6 (R : Tables) (k : ℕ) (x : Word k) : ℝ :=
  if 0 < k ∧ k < 6 then R k x / 2 else 0

def costOf6 (g f R : Tables) : Costs := fun k x t ↦
  (∑ j, rowCost g k x j) + f k x - (⌊test * g k x⌋ : ℝ) +
    (⌈chargeIn6 R k x⌉ : ℝ) + 2 * vertCost g k x (atRim k) t

variable {ι : Type} [AddCommGroup ι] (u : ι)

def residual6 (R : Tables) (h : Profile ι) (k : ℕ) (a : ι) : ℝ :=
  if 0 < k ∧ k < 6 then contribution u R h k a else 0

variable [Fintype ι]

def pair6 (g f R : Tables) (h : Profile ι) (k : ℕ) (a : ι) : ℝ :=
  charge u g h test k a + charge u g h test k (a+u) +
    flux u g f h k a - flux u g f h k (a+u) +
    residual6 u R h k a/2 + residual6 u R h k (a+u)/2

def face6 (g f R : Tables) (h : Profile ι) (k : ℕ) (a : ι) : ℝ :=
  charge u g h test k a + flux u g f h k a + residual6 u R h k a / 2

omit [Fintype ι] in
theorem residual_even6 (R : Tables) (h : Profile ι) (k : ℕ) (a : ι) :
    residual6 (-u) (evenTable R) h k (a+(5+k) • u) =
      residual6 u (evenTable R) h k a := by
  simp only [residual6, contra_even]

theorem pair_as_faces6 (g f R : Tables) (h : Profile ι) (k : ℕ) (a : ι) :
    pair6 u (evenTable g) (oddTable f) (evenTable R) h k a =
      face6 u (evenTable g) (oddTable f) (evenTable R) h k a +
      face6 (-u) (evenTable g) (oddTable f) (evenTable R) h k (a+(6+k) • u) := by
  simp only [face6, pair6, along_last, charge_even, flux_neg, residual_even6]
  ring

theorem pair_flip6 (g f R : Tables) (h : Profile ι) (k : ℕ) (a : ι) :
    pair6 (-u) (evenTable g) (oddTable f) (evenTable R) h k (a+(6+k) • u) =
      pair6 u (evenTable g) (oddTable f) (evenTable R) h k a := by
  rw [pair_as_faces6,pair_as_faces6,extend_back,neg_neg,add_comm]

omit [Fintype ι] in
theorem residual_charge (R : Tables) (h : Profile ι) (k : ℕ) (a : ι) :
    residual6 u R h k a / 2 =
      weight u h (6+k) a * chargeIn6 R k (code u h k a) := by
  unfold residual6 chargeIn6
  split
  · rw [contribution]; ring
  · ring



theorem face_eq6 (g f R : Tables) (h : Profile ι) (k : ℕ) (a : ι)
    (inj : Function.Injective (fun j : Fin (6+k) ↦ a + j.val • u)) :
    face6 u g f R h k a = (∑ j : Fin (6+k), insideRow u g h k a j) +
      weight u h (6+k) a * (f k (code u h k a) - test * g k (code u h k a) +
        chargeIn6 R k (code u h k a)) +
      2 * exterior u g h k a (a+(5+k) • u) (a+(6+k) • u) := by
  classical
  rw [face6,charge,wall_window u g h k a inj,residual_charge,at_end]
  unfold flux insideRow
  dsimp only
  simp only [contribution]
  ring

theorem face_estimate6 (g f R : Tables) (h : Profile ι) (k : ℕ) (a : ι)
    (inj : Function.Injective (fun j : Fin (6+k) ↦ a + j.val • u))
    (t : ℕ) (z : ℝ)
    (hx : exterior u g h k a (a+(5+k) • u) (a+(6+k) • u) =
      weight u h (6+k) a * (vertCost g k (code u h k a) (atRim k) t + z)) :
    face6 u g f R h k a ≤ weight u h (6+k) a *
      (costOf6 g f R k (code u h k a) t + 2 * z) := by
  rw [face_eq6 u g f R h k a inj, hx]
  have hw := weight_nonneg u h (6+k) a
  have i := inside_estimate u g h k a inj
  have x := mul_le_mul_of_nonneg_left (Int.floor_le (test * g k (code u h k a))) hw
  have y := mul_le_mul_of_nonneg_left (Int.le_ceil (chargeIn6 R k (code u h k a))) hw
  unfold costOf6
  linarith only [i,x,y]

theorem face_at_most6 (g f R : Tables) (h : Profile ι) (k : ℕ) (a : ι)
    (inj : Function.Injective (fun j : Fin (6+k) ↦ a + j.val • u))
    (le : lastHeight u h k a ≤ top u h k a) :
    face6 u g f R h k a ≤ weight u h (6+k) a *
      costOf6 g f R k (code u h k a) (outside u h k a) := by
  have e := exterior_low u g h k a (atRim k) inj (a+(6+k) • u) le
  have x := face_estimate6 u g f R h k a inj (outside u h k a) 0 (by rw [add_zero]; exact e)
  simpa only [mul_zero,add_zero] using x


theorem face_up6 (g f R : Tables) (h : Profile ι) (k : ℕ) (a : ι)
    (inj : Function.Injective (fun j : Fin (6+k) ↦ a + j.val • u))
    (m : ℕ) (ht : top u h k (a+u) = top u h k a + m)
    (he : lastHeight u h k a = top u h k (a+u)) :
    face6 u g f R h k a ≤ weight u h (6+k) (a+u) *
      evolve (costOf6 g f R) g (code u h k a) m := by
  rw [evolve_eq_overCost,← mul_assoc, weight_shift u h k a m ht]
  apply face_estimate6 u g f R h k a inj
  exact exterior_high u g h k a (atRim k) inj rfl (a+(6+k) • u) m (he.trans ht)

theorem face_back6 (g f R : Tables) (h : Profile ι) (k : ℕ) (a : ι)
    (inj : ∀ a : ι, Function.Injective (fun j : Fin (6+k) ↦ a + j.val • u))
    (m : ℕ) (ht : top u h k (a+u) = top u h k a + m) :
    face6 (-u) g f R h k (a+(6+k) • u) ≤
      weight u h (6+k) (a+u) *
      costOf6 g f R k (rev (code u h k (a+u))) (min (cut k) (digit (code u h k a) 0 + m)) := by
  have he : lastHeight (-u) h k (a+(6+k) • u) ≤ top (-u) h k (a+(6+k) • u) := by
    rw [lastHeight, extend_back, along_last, top_neg]
    have := row_le_top u h k a ⟨0,by omega⟩
    simp only [zero_smul,add_zero] at this
    omega
  have hv := face_at_most6 (-u) g f R h k _ (reverse_inj u k inj _) he
  rw [ordered_suffix u h k a m ht,along_last,weight_neg,code_neg] at hv
  rw [along_last]
  exact hv

theorem ordered_faces6 (g f R : Tables) (h : Profile ι) (k : ℕ) (a : ι)
    (inj : ∀ a : ι, Function.Injective (fun j : Fin (6+k) ↦ a + j.val • u))
    (le : top u h k a ≤ top u h k (a+u)) :
    face6 u g f R h k a + face6 (-u) g f R h k (a+(6+k) • u) ≤
    scanValue u g (costOf6 g f R) h k a * weight u h (6+(k+1)) a := by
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
    · have h₁ := face_at_most6 u g f R h k a (inj a) last
      rw [← weight_shift u h k a 0 z,pow_zero,mul_one] at h₁
      exact h₁
    · have h₂ := face_back6 u g f R h k a inj 0 z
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
    exact add_le_add (face_up6 u g f R h k a (inj _) _ hx last)
      (face_back6 u g f R h k a inj _ hx)

def Physical6 (g f R : Tables) (W : Costs) : Prop :=
  ∀ h : Profile ι, ∀ k < 6, ∀ a,
    pair6 u g f R h k a ≤ scanValue u g W h k a * weight u h (6+(k+1)) a

theorem physical_any6 (g f R : Tables)
    (inj : ∀ k < 6, ∀ a : ι, Function.Injective (fun j : Fin (6+k) ↦ a + j.val • u)) :
    Physical6 u (evenTable g) (oddTable f) (evenTable R)
      (costOf6 (evenTable g) (oddTable f) (evenTable R)) := by
  intro h k hk a
  rcases le_or_gt (top u h k a) (top u h k (a+u)) with hl|hr
  · rw [pair_as_faces6]
    exact ordered_faces6 u _ _ _ h k a (inj k hk) hl
  · have le : top (-u) h k (a+(6+k) • u) ≤ top (-u) h k (a+(6+k) • u + -u) := by
      rw [show a+(6+k) • u + -u = a+(5+k) • u by rw [at_end];abel,
        top_neg,along_last,top_neg]
      exact hr.le
    rw [← pair_flip6 u g f R h k a, pair_as_faces6, ← window_flip u _ _ h k a hr]
    have q₁ := ordered_faces6 (-u) (evenTable g) (oddTable f) (evenTable R)
      h k (a+(6+k) • u) (reverse_inj u k (inj k hk)) le
    have eq : weight (-u) h (6+(k+1)) (a+(6+k) • u) = weight u h (6+(k+1)) a := by
      simpa only [show 5+(k+1) = 6+k by omega] using weight_neg u h (k+1) a
    rw [eq] at q₁
    exact q₁

theorem injective_one6 (d k : ℕ) (hk : k < 6) (a : ZMod (d+13)) :
    Function.Injective (fun j : Fin (6+k) ↦ a + j.val • (1 : ZMod (d+13))) := by
  intro i j e
  simp only [nsmul_eq_mul, mul_one, add_right_inj] at e
  apply Fin.ext
  have h := congrArg ZMod.val e
  rwa [ZMod.val_natCast_of_lt (by omega : i.val < d+13),
    ZMod.val_natCast_of_lt (by omega : j.val < d+13)] at h

theorem geometry (d : ℕ) (g f R : Tables) :
    Physical6 (1 : ZMod (d+13)) (evenTable g) (oddTable f) (evenTable R)
      (costOf6 (evenTable g) (oddTable f) (evenTable R)) :=
  physical_any6 _ g f R (injective_one6 d)

end Quinn
end
#print axioms Quinn.face_estimate6
#print axioms Quinn.ordered_faces6
#print axioms Quinn.geometry
