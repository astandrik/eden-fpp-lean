import UpperColumn

/-! Convex domination of the repair term by the envelope with all amplitudes H.
The vector used below is an upper envelope, not a purported displacement sample. -/
open EdenReflection
noncomputable section
namespace EdenUpper

def envelope (H : ℝ) (k : ℕ) (y : ℝ) :=
  (∑ e : Fin k → Bool, |y + displacement (fun _ ↦ H) e|) /
    (Fintype.card (Fin k → Bool) : ℝ)

lemma envelope_zero (H y : ℝ) : envelope H 0 y = |y| := by
  simp [envelope,displacement]

lemma sign_head (H : ℝ) {k : ℕ} (b : Bool) (e : Fin k → Bool) :
    displacement (fun _ ↦ H) (Fin.consEquiv (fun _ : Fin (k+1) ↦ Bool) (b,e)) =
      (if b then H else -H) + displacement (fun _ ↦ H) e := by
  change displacement (fun _ : Fin (k+1) ↦ H) (Fin.cons b e) = _
  unfold displacement
  rw [Fin.sum_univ_succ]
  cases b <;> simp [sign]

lemma envelope_step (H y : ℝ) (k : ℕ) :
    envelope H (k+1) y = (envelope H k (y+H) + envelope H k (y-H))/2 := by
  let f := Fin.consEquiv (fun _ : Fin (k+1) ↦ Bool)
  unfold envelope
  rw [← Equiv.sum_comp f,Fintype.sum_prod_type,Fintype.sum_bool,
    ← Fintype.card_congr f,Fintype.card_prod,Fintype.card_bool]
  simp only [f,sign_head,if_true,Bool.false_eq_true,if_false,← add_assoc,← sub_eq_add_neg]
  push_cast
  ring

lemma abs_pair (x d H : ℝ) (h : |d| ≤ H) :
    |x+d| + |x-d| ≤ |x+H| + |x-H| := by
  obtain ⟨hl,hu⟩ := abs_le.mp h
  have a := le_abs_self (x+H)
  have b := le_abs_self (x-H)
  have c := neg_le_abs (x+H)
  have e := neg_le_abs (x-H)
  rw [abs_eq_max_neg (a:=x+d),abs_eq_max_neg (a:=x-d)]
  rcases le_total (x+d) (-(x+d)) with h₁ | h₁ <;>
    rcases le_total (x-d) (-(x-d)) with h₂ | h₂ <;>
    simp only [max_eq_left,max_eq_right,h₁,h₂] <;> linarith

lemma envelope_pair (H y d : ℝ) (hd : |d| ≤ H) (k : ℕ) :
    (envelope H k (y+d) + envelope H k (y-d))/2 ≤ envelope H (k+1) y := by
  rw [envelope_step]
  apply div_le_div_of_nonneg_right _ (by norm_num)
  unfold envelope
  rw [← add_div,← add_div,← Finset.sum_add_distrib,← Finset.sum_add_distrib]
  refine div_le_div_of_nonneg_right (Finset.sum_le_sum fun e _ ↦ ?_) (by positivity)
  let a := displacement (fun _ ↦ H) e
  have eq (z : ℝ) : y+z+a = y+a+z := by ring
  have sub (z : ℝ) : y-z+a = y+a-z := by ring
  change |y+d+a| + |y-d+a| ≤ |y+H+a| + |y-H+a|
  rw [eq d,eq H,sub d,sub H]
  exact abs_pair _ _ _ hd

lemma envelope_repair (H : ℝ) (j : ℕ) :
    envelope H (j^2) 0 = EdenFinal.repair j (fun _ ↦ H) := by
  simp only [envelope,EdenFinal.repair,zero_add]

end EdenUpper
end
