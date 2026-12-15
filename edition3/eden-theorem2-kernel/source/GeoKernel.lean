import MirrorDefs

/-! Quadratic bound on an interval by eliminating its first coordinate.
This proves both estimates without an external positivity assumption. -/
open Real
noncomputable section
namespace EdenT2
set_option autoImplicit false
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

variable {n : ℕ}

def geom (a : ℝ) (i j : Fin n) : ℝ := exp (-a * |(i.val:ℝ) - (j.val:ℝ)|)
def quad (a : ℝ) (f : Fin n → ℝ) : ℝ := ∑ i, ∑ j, geom a i j * f i * f j

lemma geom_symm (a : ℝ) (i j : Fin n) : geom a i j = geom a j i := by
  simp only [geom,abs_sub_comm (i.val:ℝ) (j.val:ℝ)]

lemma geom_zero (a : ℝ) (i : Fin (n+1)) : geom a 0 i = exp (-a * i.val) := by
  simp [geom]

lemma geom_step (a : ℝ) (i : Fin (n+1)) :
    geom a 0 i.succ = exp (-a)*geom a 0 i := by
  rw [geom_zero, geom_zero, ← exp_add,Fin.val_succ,Nat.cast_succ]
  congr 1
  ring

lemma geom_succ (a : ℝ) (i j : Fin n) :
    geom a i.succ j.succ = geom a i j := by
  simp [geom]

def push (a : ℝ) (f : Fin (n+2) → ℝ) (i : Fin (n+1)) :=
  f i.succ + if i=0 then exp (-a) * f 0 else 0

lemma push_sum (a : ℝ) (f : Fin (n+2) → ℝ) :
    ∑ i, f i = (∑ i, push a f i) + (1-exp (-a))*f 0 := by
  rw [Fin.sum_univ_succ]
  simp only [push,Finset.sum_add_distrib,Finset.sum_ite_eq',Finset.mem_univ,if_true]
  ring

lemma quad_step (a : ℝ) (f : Fin (n+2) → ℝ) :
    quad a f = quad a (push a f) + (1-exp (-a)^2)*(f 0)^2 := by
  let r := exp (-a)
  let t (i : Fin (n+1)) := f i.succ
  let g (i : Fin (n+1)) := if i=0 then r*f 0 else 0
  let L := ∑ i : Fin (n+1), geom a 0 i * t i
  have add : quad a f = (f 0)^2 + 2*(r*f 0)*L + quad a t := by
    unfold quad
    rw [Fin.sum_univ_succ]
    simp only [Fin.sum_univ_succ (n := n+1), geom_step, geom_succ, Finset.sum_add_distrib]
    simp_rw [geom_symm a (Fin.succ _) (0 : Fin (n+2)), geom_step]
    have h : geom a (0 : Fin (n+2)) 0 = 1 := by simp [geom]
    rw [h]
    unfold L r t
    simp_rw [show ∀ i : Fin (n+1), exp (-a)*geom a 0 i*f 0*f i.succ =
        exp (-a)*f 0*(geom a 0 i*f i.succ) from fun i ↦ by ring,
      show ∀ i : Fin (n+1), exp (-a)*geom a 0 i*f i.succ*f 0 =
        exp (-a)*f 0*(geom a 0 i*f i.succ) from fun i ↦ by ring,
      ← Finset.mul_sum]
    ring
  have expand : quad a (push a f) = quad a t + r*f 0*L + r*f 0*L + (r*f 0)^2 := by
    have split (i j : Fin (n+1)) :
        geom a i j * push a f i * push a f j =
        geom a i j * t i * t j + geom a i j * g i * t j +
        geom a i j * t i * g j + geom a i j * g i * g j := by
      change geom a i j * (t i + g i) * (t j + g j) = _
      ring
    simp only [quad,split,Finset.sum_add_distrib]
    have left : ∑ i, ∑ j, geom a i j*g i*t j = r*f 0*L := by
      simp only [g,mul_ite,mul_zero,ite_mul,zero_mul,Finset.sum_ite_irrel,
        Finset.sum_const_zero,Finset.sum_ite_eq',Finset.mem_univ,if_true]
      unfold L
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i _
      ring
    have right : ∑ i, ∑ j, geom a i j*t i*g j = r*f 0*L := by
      rw [← left,Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro i _
      apply Finset.sum_congr rfl
      intro j _
      rw [geom_symm a j i]
      ring
    have last : ∑ i, ∑ j, geom a i j*g i*g j = (r*f 0)^2 := by
      simp [g,mul_ite,ite_mul,geom,pow_two]
    rw [left,right,last]
  rw [add,expand]
  dsimp only [r]
  ring

lemma geom_coeff {a : ℝ} (ha : 0 ≤ a) : 1 - exp (-a) ≤ (1+exp (-a))*(a/2) := by
  let f (x : ℝ) := (x+2)*exp (-x)+x-2
  have der (x : ℝ) : HasDerivAt f (1 - (x+1)*exp (-x)) x := by
    have d := ((((hasDerivAt_id' x).add_const 2).mul (hasDerivAt_id' x).neg.exp).add
      (hasDerivAt_id' x)).sub_const 2
    simp only [Pi.neg_apply, Pi.mul_apply, Pi.add_apply] at d
    convert d using 1 <;> first | rfl | ring
  have inc : Monotone f := by
    apply monotone_of_hasDerivAt_nonneg der
    intro x
    change (0:ℝ) ≤ 1 - (x+1)*exp (-x)
    rw [sub_nonneg, exp_neg, ← div_eq_mul_inv, div_le_iff₀ (exp_pos x), one_mul]
    exact add_one_le_exp x
  have e := inc ha
  norm_num [f] at e
  linarith only [e]

lemma geom_cost {a : ℝ} (ha : 0 ≤ a) (t x : ℝ) :
    2*t*((1-exp (-a))*x) ≤ (1-exp (-a)^2)*x^2 + t^2*(a/2) := by
  have nz : 0 ≤ 1-exp (-a) := sub_nonneg.mpr (exp_le_one_iff.mpr (neg_nonpos.mpr ha))
  apply le_of_mul_le_mul_left _ (show 0 < 1+exp (-a) by positivity)
  have f := mul_nonneg nz (sq_nonneg ((1+exp (-a))*x-t))
  have g := mul_le_mul_of_nonneg_left (geom_coeff ha) (sq_nonneg t)
  linarith only [f,g]

theorem quad_lower {a : ℝ} (ha : 0 ≤ a) (t : ℝ) (n : ℕ) (f : Fin (n+1) → ℝ) :
    2*t*(∑ i, f i) ≤ quad a f + t^2*(1+n*(a/2)) := by
  induction n with
  | zero =>
    simp [quad,geom]
    nlinarith only [sq_nonneg (t-f 0)]
  | succ n ih =>
    rw [quad_step,push_sum a f,Nat.cast_succ]
    linarith only [ih (push a f), geom_cost ha t (f 0)]


/- Exchange and the estimate on normalized weights follow Kernel.lean in
the original paper supplement. The energy comparison is now unconditional. -/
variable {ι : Type} [Fintype ι]

theorem exchange (K : ι → ι → ℝ) (symm : ∀ i j, K i j = K j i)
    (u v : ι → ℝ) :
    (∑ i, ∑ j, K i j * u i * v j) = ∑ i, ∑ j, K i j * v i * u j := by
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  rw [symm j i]
  ring

theorem row_eval (K : ι → ι → ℝ) (u v : ι → ℝ) :
    (∑ i, ∑ j, K i j * u i * v j) = ∑ i, u i * ∑ j, K i j * v j := by
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring


lemma ratio_of_energy (K : ι → ι → ℝ) (symm : ∀ i j, K i j = K j i)
    (nonneg : ∀ i j, 0 ≤ K i j) (p : ι → ℝ) (hp : ∀ i, 0 ≤ p i)
    (kp : ∀ i, 0 < ∑ j, K i j * p j) {W : ℝ}
    (energy : ∀ f : ι → ℝ, 2 * (∑ i, f i) ≤ (∑ i, ∑ j, K i j * f i * f j) + W) :
    (∑ i, p i / (∑ j, K i j * p j)) ≤ W := by
  let u := fun i ↦ (∑ j, K i j * p j)⁻¹
  let v := fun i ↦ p i * u i
  let r := fun i ↦ p i * u i^2
  have sq : (∑ i, ∑ j, K i j * v i * v j) ≤ ∑ i, v i := by
    have term (i j : ι) :
        2*(K i j * v i * v j) ≤ K i j * r i * p j + K i j * p i * r j := by
      have t := mul_nonneg (mul_nonneg (mul_nonneg (nonneg i j) (hp i)) (hp j))
        (sq_nonneg (u i-u j))
      dsimp only [v,r]
      linarith only [t]
    have h := Finset.sum_le_sum (s:=Finset.univ) (fun i _ ↦
      Finset.sum_le_sum (s:=Finset.univ) (fun j _ ↦ term i j))
    simp only [← Finset.mul_sum, Finset.sum_add_distrib] at h
    have red : (∑ i, ∑ j, K i j * r i * p j) = ∑ i, v i := by
      rw [row_eval K r p]
      apply Finset.sum_congr rfl
      intro i _
      have hpos := (kp i).ne'
      dsimp only [r,v,u]
      field_simp
    rw [exchange K symm p r, red] at h
    linarith only [h]

  have z : ∑ i, v i ≤ W := by linarith only [sq,energy v]
  simpa only [v,u,div_eq_mul_inv] using z

open EdenMirror

def dist {H : ℕ} (i j : I H) := |(ht H i:ℝ) - ht H j|

lemma geom_dist {H : ℕ} (a : ℝ) (i j : I H) :
    geom a i j = exp (-a * dist i j) := by
  simp [dist,ht,geom]

lemma dist_symm {H : ℕ} (i j : I H) : dist i j = dist j i := abs_sub_comm _ _

lemma kernel_energy {H : ℕ} {a : ℝ} (ha : 0 ≤ a) (p : I H → ℝ) (t : ℝ) :
    2*t*(∑ i, p i) ≤ (∑ i, ∑ j, exp (-a * dist i j)*p i*p j) + t^2*(1+H*a) := by
  have h := quad_lower ha t (2*H) p
  rw [show (1:ℝ)+((2*H:ℕ):ℝ)*(a/2)=1+H*a by push_cast; ring] at h
  simpa only [quad,geom_dist] using h

theorem kernel_mean {H : ℕ} {a : ℝ} (ha : 0 ≤ a) (p : I H → ℝ) :
    (∑ i, p i)^2 / (1 + H*a) ≤ (∑ i, ∑ j, exp (-a * dist i j)*p i*p j) := by
  have hw : (0:ℝ) < 1+H*a := by positivity
  have h := kernel_energy ha p ((∑ i, p i)/(1+H*a))
  field_simp at h ⊢
  linarith only [h]

theorem kernel_ratio {H : ℕ} {a : ℝ} (ha : 0 ≤ a) (p : I H → ℝ) (hp : ∀ i, 0 ≤ p i)
    (kp : ∀ i, 0 < ∑ j, exp (-a * dist i j) * p j) :
    (∑ i, p i / (∑ j, exp (-a * dist i j) * p j)) ≤ 1 + H*a := by
  apply ratio_of_energy (fun i j ↦ exp (-a * dist i j)) _ (fun i j ↦ (exp_pos _).le) p hp kp
  · intro f
    simpa only [one_pow,one_mul,mul_one] using kernel_energy ha f 1
  · intro i j
    rw [dist_symm]

#print axioms EdenT2.kernel_mean
#print axioms EdenT2.kernel_ratio

end EdenT2
end

