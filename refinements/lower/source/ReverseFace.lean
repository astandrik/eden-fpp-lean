import Faces
import Wall

noncomputable section
namespace EdenLower

variable {ι : Type} [AddCommGroup ι] (u : ι)

theorem contra_even (g : Tables) (h : Profile ι) (k : ℕ) (a : ι) :
    contribution (-u) (evenTable g) h k (a+(5+k) • u) =
      contribution u (evenTable g) h k a := by
  rw [contribution, code_neg, weight_neg, even_flip, contribution]

theorem contra_odd (g : Tables) (h : Profile ι) (k : ℕ) (a : ι) :
    contribution (-u) (oddTable g) h k (a+(5+k) • u) =
      -contribution u (oddTable g) h k a := by
  rw [contribution, code_neg, weight_neg, odd_flip, neg_mul, contribution]

theorem exterior_even (g : Tables) (h : Profile ι) (k : ℕ) (a i j : ι) :
    exterior (-u) (evenTable g) h k (a+(5+k) • u) i j =
      exterior u (evenTable g) h k a i j := by
  simp only [exterior, contra_even]

theorem flux_neg (g f : Tables) (h : Profile ι) (k : ℕ) (a : ι) :
    flux (-u) (evenTable g) (oddTable f) h k (a+(5+k) • u) =
      -flux u (evenTable g) (oddTable f) h k a := by
  simp only [flux, contra_odd, exterior_even, smul_neg, add_sub_cancel_right,
    sub_neg_eq_add, ← sub_eq_add_neg]
  ring

theorem residual_even (R : Tables) (h : Profile ι) (k : ℕ) (a : ι) :
    residual (-u) (evenTable R) h k (a+(5+k) • u) =
      residual u (evenTable R) h k a := by
  simp only [residual, contra_even]

variable [Fintype ι]

theorem charge_even (g : Tables) (h : Profile ι) (c : ℝ) (k : ℕ) (a : ι) :
    charge (-u) (evenTable g) h c k (a+(5+k) • u) =
      charge u (evenTable g) h c k a := by
  simp only [charge, contra_even, wall_neg]

theorem pair_as_faces (g f R : Tables) (h : Profile ι) (k : ℕ) (a : ι) :
    pair u (evenTable g) (oddTable f) (evenTable R) h k a =
      face u (evenTable g) (oddTable f) (evenTable R) h k a +
      face (-u) (evenTable g) (oddTable f) (evenTable R) h k (a+(6+k) • u) := by
  simp only [face, pair, along_last, charge_even, flux_neg, residual_even]
  ring

theorem pair_flip (g f R : Tables) (h : Profile ι) (k : ℕ) (a : ι) :
    pair (-u) (evenTable g) (oddTable f) (evenTable R) h k (a+(6+k) • u) =
      pair u (evenTable g) (oddTable f) (evenTable R) h k a := by
  rw [pair_as_faces,pair_as_faces,extend_back,neg_neg,add_comm]

omit [Fintype ι] in
theorem window_flip (g : Tables) (W : Costs) (h : Profile ι) (k : ℕ) (a : ι)
    (lt : top u h k (a+u) < top u h k a) :
    scanValue (-u) g W h k (a+(6+k) • u) = scanValue u g W h k a := by
  have shift : a+(6+k) • u + -u = a+(5+k) • u := by rw [at_end]; abel
  have e : gap (-u) h k (a+(6+k) • u) = gap u h k a := by
    unfold gap
    rw [shift,top_neg,along_last,top_neg]
    omega
  have nz : gap u h k a ≠ 0 := by unfold gap; omega
  have fo : forward (-u) h k (a+(6+k) • u) = forward u h k a := by
    unfold forward
    rw [shift,top_neg,along_last,top_neg,if_pos lt.le,if_neg lt.not_ge,code_neg]
  rw [scanValue,scanValue,e,if_neg nz,if_neg nz,fo]

end EdenLower
end
#print axioms EdenLower.pair_flip
#print axioms EdenLower.window_flip
