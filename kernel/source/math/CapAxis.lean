import CapInitial

/-! Reflection cancels the mixed term in the quadratic penalty. First repeat a
fixed horizontal block, then make the correction arbitrarily small, and finally
increase the block length. Only the original lattice expectation is used. -/
namespace EdenCap
open EdenUpper EdenAxis OAI.PlanarFPP MeasureTheory
noncomputable section
set_option maxHeartbeats 1500000

theorem affine_limit (x y K : ℝ) (h : ∀ n : ℕ, n * x ≤ n * y + K) : x ≤ y := by
  by_contra! hxy
  have pos := sub_pos.mpr hxy
  obtain ⟨j,hj⟩ := exists_nat_gt (K / (x-y))
  linarith only [h j, (div_lt_iff₀ pos).mp hj]

theorem remove_penalty (x y K : ℝ) (h : ∀ ε : ℝ, 0 < ε → x ≤ y + ε*K) : x ≤ y := by
  by_contra! hxy
  let ε := (x-y) / (|K|+1)
  have positive : 0 < |K|+1 := by positivity
  have he : 0 < ε := div_pos (sub_pos.mpr hxy) positive
  have small : ε * K < ε * (|K|+1) :=
    mul_lt_mul_of_pos_left (by linarith only [le_abs_self K]) he
  have eq : ε * (|K|+1) = x-y := div_mul_cancel₀ _ positive.ne'
  linarith only [small,eq,h ε he]

theorem vertical_penalty (y ε : ℝ) (he : 0 < ε) : |y| ≤ 1 / ε + ε*y^2 := by
  have a : 0 ≤ (ε * |y| - 1)^2 := sq_nonneg _
  rw [sub_sq, mul_pow, sq_abs] at a
  rw [← sub_le_iff_le_add, le_div_iff₀ he]
  nlinarith only [a,mul_nonneg he.le (abs_nonneg y)]

namespace Plan.Buffer
variable {σ : Type} {sites : σ → Finset Label} {W : σ → ℤ}
  {p : Plan sites W} (b : p.Buffer)

def overhead (i : σ) : ℝ := 8 + 12 * ((sites i).card:ℝ) + b.resource 0 0 i

def penalty (i : σ) (n : ℕ) : ℝ := b.weight n 0 i 12 ^ 2

def charge (i : σ) (n : ℕ) (ε : ℝ) : ℝ :=
  (n:ℝ) * cap + b.overhead i + ε * b.penalty i n

theorem block (q : Vertex) (x y : ℤ) (i : σ) (n : ℕ) (L ε : ℝ) (he : 0 < ε)
    (endValue : ∀ d : ℤ, (value q {(x+(n+4),y+d)} + value q {(x+(n+4),y-d)}) / 2 ≤
      L + ε*(d:ℝ)^2) :
    value q {(x,y)} ≤ b.charge i n ε + L := by
  obtain ⟨B,_,h,w,cost⟩ := initial (paired_obeys q y) x y (sites i)
  have le : x+4 ≤ x+((n:ℤ)+4) := by omega
  have hB := b.local_bound (paired_obeys q y) (paired_decreases q y) he
    (finish p q y _ L ε he endValue) le i B _ 12 h w
  have ht := (paired_start q x y).trans
    (add_le_add_right (cost.trans (add_le_add_right hB _)) _)
  apply ht.trans
  unfold bound charge overhead penalty weight resource
  push_cast
  exact le_of_eq (by ring)

theorem repeat_blocks (i : σ) (n : ℕ) (ε : ℝ) (he : 0 < ε)
    (j : ℕ) (x y : ℤ) :
    value (x+(j:ℤ)*(n+4),0) {(x,y)} ≤
      (j:ℝ) * b.charge i n ε + 1/ε + ε*(y:ℝ)^2 := by
  induction j generalizing x y with
  | zero =>
    simp only [Nat.cast_zero, zero_mul, add_zero, zero_add]
    exact (value_vertical x y).trans (vertical_penalty _ _ he)
  | succ j ih =>
    let q : Vertex := (x+((j+1:ℕ):ℤ)*(n+4),0)
    have hq : q = (x+(n+4)+(j:ℤ)*(n+4),0) := by
      unfold q
      push_cast
      congr 1
      ring
    let L := (j:ℝ) * b.charge i n ε + 1/ε + ε*(y:ℝ)^2
    have doneAt (d : ℤ) :
        (value q {(x+(n+4),y+d)} + value q {(x+(n+4),y-d)}) / 2 ≤ L + ε*(d:ℝ)^2 := by
      rw [hq]
      have h := add_le_add (ih (x+(n+4)) (y+d)) (ih (x+(n+4)) (y-d))
      rw [Int.cast_add,Int.cast_sub] at h
      unfold L
      linarith only [h]
    refine (b.block q x y i n L ε he doneAt).trans ?_
    unfold L
    rw [Nat.cast_succ]
    exact le_of_eq (by ring)

theorem unit_bound (i : σ) (n : ℕ) (ε : ℝ) (he : 0 < ε) :
    mu * ((n:ℝ)+4) ≤ b.charge i n ε := by
  apply affine_limit _ _ (1/ε)
  intro j
  have h := b.repeat_blocks i n ε he j 0 0
  simp only [Int.cast_zero, zero_add, zero_pow (by decide : 2 ≠ 0), mul_zero, add_zero] at h
  have eq : value ((j:ℤ)*(n+4),0) {(0,0)} =
      ∫ w, point (j*(n+4)) w ∂law := by
    unfold value point
    simp only [time_singleton, axis_scale, Nat.cast_mul, Nat.cast_add, Nat.cast_ofNat]
    rfl
  have key := (mu_le_mean (j*(n+4))).trans (eq.symm.le.trans h)
  push_cast at key
  linarith only [key]

include b in
theorem upper (i : σ) : mu ≤ cap := by
  apply affine_limit _ _ (b.overhead i - 4*mu)
  intro n
  have h := remove_penalty (mu * ((n:ℝ)+4)) ((n:ℝ)*cap + b.overhead i)
    (b.penalty i n) (b.unit_bound i n)
  linarith only [h]

end Plan.Buffer
end
end EdenCap
