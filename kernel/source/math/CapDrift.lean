import CapRows

/-! A strict quadratic correction deals with arbitrary internal cycles.
The price inequality has a uniform unit drift in the sum over all arrows.
A common finite scaling absorbs one unit of possible vertical motion per arrow. -/
namespace EdenCap
open EdenUpper
noncomputable section
set_option maxHeartbeats 1500000

def cap : ℝ := 434953314 / 1000000000

def go (b : Bool) : ℤ := if b then 1 else 0
def change (p q : ℤ) (b : Bool) : ℝ :=
  ((q - (if b then 434953314 else 0) - p : ℤ) : ℝ) / 1000000000

theorem cap_pos : 0 < cap := by norm_num [cap]

/-- At every step the corrected resource drops by at least ε on average. -/
theorem drift {m : ℕ} (d : Fin m → ℝ) (A J scale V L ε t : ℝ)
    (hs : 2 * (m:ℝ) ≤ scale) (hj : 0 ≤ J) (ha : J+1 ≤ A)
    (hp : ∑ e, d e ≤ -1) (hd : ∀ e, (1 + scale * d e)^2 ≤ J) (he : 0 < ε) :
    1 + ∑ e, (V + d e + L + ε * (A + (1 + scale * d e))^2 + (t+ε)) ≤
      (m:ℝ) * (V + L + ε * A^2 + t) := by
  let z (e : Fin m) := 1 + scale * d e
  have sm : ∑ e, z e ≤ -(m:ℝ) := by
    simp only [z, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul, mul_one, ← Finset.mul_sum]
    have a := mul_le_mul_of_nonneg_left hp (show 0 ≤ scale by linarith)
    linarith
  have sq : ∑ e, (A + z e)^2 ≤ (m:ℝ) * (A^2 - 1) := by
    have hz : ∑ e, (z e)^2 ≤ (m:ℝ)*J := by
      simpa only [Finset.sum_const, Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
        using Finset.sum_le_sum (s := Finset.univ) (fun e _ ↦ hd e)
    have h₁ := mul_le_mul_of_nonneg_left sm (show 0 ≤ 2*A by linarith)
    have h₂ := mul_le_mul_of_nonneg_left (show J+1 ≤ 2*A by linarith) (Nat.cast_nonneg m)
    simp only [add_sq, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ,
      Fintype.card_fin, nsmul_eq_mul, ← Finset.mul_sum]
    linarith only [hz,h₁,h₂]
  change 1 + ∑ e, (V + d e + L + ε * (A + z e)^2 + (t+ε)) ≤ _
  simp only [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul, ← Finset.mul_sum]
  linarith only [hp,mul_le_mul_of_nonneg_left sq he.le]

variable {σ : Type} {sites : σ → Finset Label} {W : σ → ℤ}

namespace Plan
variable (p : Plan sites W)

def delta (i : σ) (e : Fin (p.m i)) := change (W i) (W (p.dest i e)) (p.adv i e)

theorem falls (i : σ) : ∑ e, p.delta i e ≤ -1 := by
  have h := p.cost i
  have a : (∑ e, (W (p.dest i e) - (if p.adv i e then (434953314:ℤ) else 0) - W i)) ≤
      (-1000000000 : ℤ) := by omega
  have b := Int.cast_le (R := ℝ) |>.mpr a
  unfold delta change
  rw [← Finset.sum_div, div_le_iff₀ (by norm_num)]
  norm_num only [Int.cast_sum, Int.cast_neg, Int.cast_ofNat] at b
  linarith only [b]

theorem positive (i : σ) : 0 < p.m i := by
  by_contra! h
  have g : IsEmpty (Fin (p.m i)) :=
    ⟨fun e ↦ by have := e.isLt; omega⟩
  have t := p.falls i
  norm_num at t

/-- All constants are chosen once for the finite table. -/
structure Buffer (p : Plan sites W) where
  low : ℝ
  scale : ℝ
  J : ℝ
  floor : ∀ i, low ≤ (W i : ℝ) / 1000000000
  many : ∀ i, 2 * (p.m i : ℝ) ≤ scale
  nonneg : 0 ≤ J
  jumps : ∀ i e, (1 + scale * p.delta i e)^2 ≤ J

theorem buffer [Finite σ] : Nonempty p.Buffer := by
  obtain ⟨low,hl⟩ := (Set.finite_range (fun i ↦ (W i:ℝ) / 1000000000)).bddBelow
  obtain ⟨scale,hs⟩ := (Set.finite_range (fun i ↦ 2 * (p.m i:ℝ))).bddAbove
  let jump (z : σ × σ × Bool) := (1 + scale * change (W z.1) (W z.2.1) z.2.2)^2
  obtain ⟨J,hj⟩ := (Set.finite_range jump).bddAbove
  exact ⟨⟨low,scale,max 0 J, fun i ↦ hl ⟨i,rfl⟩, fun i ↦ hs ⟨i,rfl⟩,
    le_max_left .., fun i e ↦ (hj ⟨(i,p.dest i e,p.adv i e),rfl⟩).trans (le_max_right ..)⟩⟩

namespace Buffer
variable {p} (b : p.Buffer)

def resource (z x : ℤ) (i : σ) : ℝ :=
  ((z:ℝ) - x) * cap + (W i:ℝ) / 1000000000 - b.low

def weight (z x : ℤ) (i : σ) (r : ℕ) : ℝ :=
  r + b.scale * b.resource z x i + b.J + 1

def bound (z x : ℤ) (i : σ) (r : ℕ) (L ε : ℝ) : ℝ :=
  b.resource z x i + L + ε * b.weight z x i r ^ 2

theorem resource_nonneg {z x : ℤ} (h : x ≤ z) (i : σ) : 0 ≤ b.resource z x i := by
  unfold resource
  have a := mul_nonneg (sub_nonneg.mpr (Int.cast_le.mpr h)) cap_pos.le
  linarith only [a,b.floor i]

theorem weight_lower {z x : ℤ} (h : x ≤ z) (i : σ) (r : ℕ) :
    (r:ℝ) + (b.J+1) ≤ b.weight z x i r := by
  have pos : 0 ≤ b.scale := (show 0 ≤ 2 * (p.m i:ℝ) by positivity).trans (b.many i)
  unfold weight
  linarith only [mul_nonneg pos (b.resource_nonneg h i)]

theorem resource_step (z x : ℤ) (i : σ) (e : Fin (p.m i)) :
    b.resource z (x + go (p.adv i e)) (p.dest i e) = b.resource z x i + p.delta i e := by
  unfold resource delta go cap change
  cases p.adv i e <;> simp only [Bool.false_eq_true,if_false,if_true] <;> push_cast <;> ring

theorem step {z x : ℤ} (h : x ≤ z) (i : σ) (r : ℕ) (L ε t : ℝ) (he : 0 < ε) :
    1 + ∑ e, (b.bound z (x + go (p.adv i e)) (p.dest i e) (r+1) L ε + (t+ε)) ≤
      (p.m i:ℝ) * (b.bound z x i r L ε + t) := by
  have hw (e : Fin (p.m i)) :
      b.weight z (x + go (p.adv i e)) (p.dest i e) (r+1) =
        b.weight z x i r + (1 + b.scale * p.delta i e) := by
    rw [weight, b.resource_step, weight, Nat.cast_succ]
    ring
  have ha := b.weight_lower h i r
  simp only [bound, hw, b.resource_step]
  exact drift (p.delta i) _ _ _ _ _ _ _ (b.many i) b.nonneg
    (by linarith only [ha,Nat.cast_nonneg (α := ℝ) r]) (p.falls i) (b.jumps i) he

end Buffer
end Plan
end
end EdenCap
