import TableBridge

/-! Locality, reflection and the boundary terms of the height generator on one window. -/
noncomputable section
namespace EdenLower

variable {ι : Type} [AddCommGroup ι] (u : ι)

/-- Reversing the direction and starting from the other end preserves the maximum. -/
theorem peak_neg (h : Profile ι) (a : ι) (n : ℕ) :
    peak (-u) h (a + n • u) n = peak u h a n := by
  induction n with
  | zero => simp [peak]
  | succ n ih =>
    rw [peak_end u h a n, peak, show a + (n+1) • u + -u = a + n • u by
      rw [add_smul, one_smul]
      abel, ih, max_comm]

theorem top_neg (h : Profile ι) (k : ℕ) (a : ι) :
    top (-u) h k (a + (5+k) • u) = top u h k a :=
  peak_neg u h a (5+k)

theorem weight_neg (h : Profile ι) (k : ℕ) (a : ι) :
    weight (-u) h (6+k) (a + (5+k) • u) = weight u h (6+k) a := by
  rw [show 6+k = 5+k+1 by omega, weight, weight, peak_neg]

theorem row_neg (k : ℕ) (a : ι) (j : Fin (6+k)) :
    a + (5+k) • u + j.val • (-u) = a + j.rev.val • u := by
  have reflect : 5+k = j.rev.val + j.val := by rw [Fin.val_rev]; omega
  rw [neg_nsmul, reflect, add_smul]
  abel

theorem code_neg (h : Profile ι) (k : ℕ) (a : ι) :
    code (-u) h k (a + (5+k) • u) = rev (code u h k a) := by
  funext j
  unfold code rev
  rw [peak_neg, row_neg]

theorem injective_neg (k : ℕ) (a : ι)
    (inj : Function.Injective (fun j : Fin (6+k) ↦ a + j.val • u)) :
    Function.Injective (fun j : Fin (6+k) ↦ a + (5+k) • u + j.val • (-u)) := by
  intro i j e
  simp only [row_neg] at e
  exact Fin.rev_injective (inj e)

theorem injective_one (d k : ℕ) (hk : k < 5) (a : ZMod (d+13)) :
    Function.Injective (fun j : Fin (6+k) ↦ a + j.val • (1 : ZMod (d+13))) := by
  intro i j e
  simp only [nsmul_eq_mul, mul_one, add_right_inj] at e
  apply Fin.ext
  have h := congrArg ZMod.val e
  rwa [ZMod.val_natCast_of_lt (by omega : i.val < d+13),
    ZMod.val_natCast_of_lt (by omega : j.val < d+13)] at h

/-- Only the heights in these n+1 positions can affect the maximum. -/
theorem peak_congr (h H : Profile ι) (a : ι) (n : ℕ)
    (same : ∀ j ≤ n, h (a+j • u) = H (a+j • u)) :
    peak u h a n = peak u H a n := by
  induction n with
  | zero => simpa [peak] using same 0 le_rfl
  | succ n ih =>
    rw [peak_end, peak_end, same (n+1) le_rfl, ih (fun j hj ↦ same j (by omega))]

open scoped Classical

theorem contribution_update_outside (g : Tables) (h : Profile ι) (k : ℕ) (a i : ι)
    (out : i ∉ Set.range (fun j : Fin (6+k) ↦ a + j.val • u)) (x : ℤ) :
    contribution u g (Function.update h i x) k a = contribution u g h k a := by
  have same (j : ℕ) (hj : j ≤ 5+k) :
      Function.update h i x (a + j • u) = h (a + j • u) :=
    Function.update_of_ne (fun eq ↦ out ⟨⟨j, by omega⟩, eq⟩) _ _
  have maxima := peak_congr u _ _ _ _ same
  have words : code u (Function.update h i x) k a = code u h k a := by
    funext j
    unfold code
    rw [maxima, same j.val (by omega)]
  unfold contribution
  rw [words, show 6+k = 5+k+1 by omega, weight, weight, maxima]

private theorem split_endpoint {n : ℕ} (p : Fin n) (keep : Fin n → Prop)
    [DecidablePred keep] (hp : ∀ j, keep j ↔ j ≠ p) (f : Fin n → ℝ) :
    ∑ j, f j = (∑ j, if keep j then f j else 0) + f p := by
  rw [← Fintype.sum_ite_eq' p f, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  by_cases e : j = p <;> simp [hp, e]

variable [Fintype ι]

theorem wall_neg (h : Profile ι) (F : Profile ι → ℝ) :
    wall (-u) h F = wall u h F := by
  unfold wall
  apply Finset.sum_congr rfl
  intro i _
  rw [sub_neg_eq_add, ← sub_eq_add_neg]
  exact add_right_comm ..

/-- Separate the two exterior inputs after discarding all rows outside the window. -/
theorem wall_window (g : Tables) (h : Profile ι) (k : ℕ) (a : ι)
    (inj : Function.Injective (fun j : Fin (6+k) ↦ a + j.val • u)) :
    wall u h (fun H ↦ contribution u g H k a) =
      (∑ j : Fin (6+k),
        let i := a + j.val • u
        (contribution u g (Function.update h i (h i+1)) k a - contribution u g h k a) +
        (if j.val < 5+k then exterior u g h k a i (i+u) else 0) +
        (if 0 < j.val then exterior u g h k a i (i-u) else 0)) +
      exterior u g h k a (a+(5+k) • u) ((a+(5+k) • u)+u) +
      exterior u g h k a a (a-u) := by
  let row (j : Fin (6+k)) := a + j.val • u
  let E (i : ι) := contribution u g (Function.update h i (h i+1)) k a - contribution u g h k a
  let R (i : ι) := exterior u g h k a i (i+u)
  let L (i : ι) := exterior u g h k a i (i-u)
  have reduced : wall u h (fun H ↦ contribution u g H k a) =
      ∑ j, (E (row j) + R (row j) + L (row j)) := by
    symm
    refine Fintype.sum_of_injective row inj _ (fun i ↦ E i + R i + L i) ?_ (fun _ ↦ rfl)
    intro i out
    simp [E, R, L, exterior, contribution_update_outside u g h k a i out]
  let last : Fin (6+k) := ⟨5+k, by omega⟩
  let first : Fin (6+k) := ⟨0, by omega⟩
  have right := split_endpoint last (fun j ↦ j.val < 5+k)
    (by intro j; rw [Ne, Fin.ext_iff]; dsimp [last]; omega)
    (fun j ↦ R (row j))
  have left := split_endpoint first (fun j ↦ 0 < j.val)
    (by intro j; rw [Ne, Fin.ext_iff]; dsimp [first]; omega)
    (fun j ↦ L (row j))
  have start : row first = a := by simp [row, first]
  rw [reduced, Finset.sum_add_distrib, Finset.sum_add_distrib, right, left, start]
  dsimp only [E, R, L, row, last]
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib]
  abel

end EdenLower
end
