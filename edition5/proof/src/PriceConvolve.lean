import PriceShift
import PriceDigits

/-! Three polynomial convolutions produce 156 simultaneous dot products.
The right support has 133 levels, with a 23-level transition. -/
namespace EdenPrice.Lanes
open EdenFitted

set_option autoImplicit false
set_option maxHeartbeats 2500000
set_option maxRecDepth 16000

def coefficients (x : ℕ → ℤ) : Triple :=
  ⟨series 133 (fun i ↦ x (3*i)),series 133 (fun i ↦ x (3*i+1)),
   series 133 (fun i ↦ x (3*i+2))⟩

def signals (f : ℕ → ℕ → ℤ) : Triple :=
  ⟨series 156 (f 0),series 156 (f 1),series 156 (f 2)⟩

def aligned (f : ℕ → ℕ → ℤ) (t j : ℕ) : ℤ := f (j%3) (132-j/3+t)

def inner (x y : ℕ → ℤ) : ℤ := ∑ j ∈ Finset.range 399, x j*y j

def convolution (x y : Triple) : ℤ :=
  let w : ℤ := ((1 : ℕ) <<< (256*132) : ℕ)
  (x.x*y.x + x.y*y.y + x.z*y.z + w/2)/w

def Allowed (f : ℕ → ℕ → ℤ) : Prop :=
  ∀ c < 3, (∀ k, |f c k| ≤ (2:ℤ)^64) ∧ (∀ k ≥ 156, f c k = 0)

theorem sum_three (n : ℕ) (f : ℕ → ℤ) :
    ∑ i ∈ Finset.range (3*n), f i =
    (∑ i ∈ Finset.range n, f (3*i)) + (∑ i ∈ Finset.range n, f (3*i+1)) +
    ∑ i ∈ Finset.range n, f (3*i+2) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.mul_succ]
    simp only [Finset.sum_range_succ]
    rw [ih]
    ring

theorem series_tail (f : ℕ → ℤ) (hf : ∀ t ≥ 156, f t = 0) (d : ℕ) :
    series (d+156) f = series 156 f := by
  rw [Nat.add_comm,series_cut]
  have hz : series d (fun t ↦ f (156+t)) = 0 := by
    unfold series
    refine Finset.sum_eq_zero fun k _ ↦ ?_
    dsimp only
    rw [hf (156+k) (by omega),zero_mul]
  rw [hz,mul_zero,add_zero]

theorem interleaved (x : ℕ → ℤ) (f : ℕ → ℕ → ℤ) (hf : Allowed f) :
    (∑ j ∈ Finset.range 399,
      x j * radix^(132-(132-j/3)) * series ((132-j/3)+156) (f (j%3))) =
    (coefficients x).x*(signals f).x + (coefficients x).y*(signals f).y +
    (coefficients x).z*(signals f).z := by
  calc
    _ = ∑ j ∈ Finset.range 399,
        x j * ((2:ℤ)^(256*(j/3))) * series 156 (f (j%3)) := by
      refine Finset.sum_congr rfl fun j hj ↦ ?_
      have hj' := Finset.mem_range.mp hj
      rw [series_tail _ (hf _ (by omega)).2,show 132-(132-j/3)=j/3 by omega]
      rw [radix,pow_mul]
    _ = _ := by
      rw [sum_three 133]
      change _ = series 133 (fun i ↦ x (3*i)) * series 156 (f 0) +
        series 133 (fun i ↦ x (3*i+1)) * series 156 (f 1) +
        series 133 (fun i ↦ x (3*i+2)) * series 156 (f 2)
      have place (i r : ℕ) (hr : r<3) : (3*i+r)/3=i ∧ (3*i+r)%3=r := by omega
      unfold series
      rw [Finset.sum_mul,Finset.sum_mul,Finset.sum_mul]
      refine congrArg₂ (·+·) (congrArg₂ (·+·) ?_ ?_) ?_
      · refine Finset.sum_congr rfl fun i _ ↦ ?_
        rw [show 3*i/3=i by omega,show 3*i%3=0 by omega]
      · refine Finset.sum_congr rfl fun i _ ↦ ?_
        rw [(place i 1 (by decide)).1,(place i 1 (by decide)).2]
      · refine Finset.sum_congr rfl fun i _ ↦ ?_
        rw [(place i 2 (by decide)).1,(place i 2 (by decide)).2]

/-- No positivity or sign assumptions on the matrix or the three-channel input. -/
theorem convolution_eq (x : ℕ → ℤ) (f : ℕ → ℕ → ℤ)
    (hx : ∀ j < 399, |x j| ≤ (2:ℤ)^148) (hf : Allowed f) :
    convolution (coefficients x) (signals f) =
      series 156 (fun t ↦ inner x (aligned f t)) := by
  have hs : (∑ j ∈ Finset.range 399, |x j| * (2:ℤ)^64) ≤
      399 * ((2:ℤ)^148 * 2^64) := by
    calc
      _ ≤ ∑ _j ∈ Finset.range 399, (2:ℤ)^148 * 2^64 :=
        Finset.sum_le_sum fun j hj ↦ mul_le_mul_of_nonneg_right
          (hx j (Finset.mem_range.mp hj)) (by decide)
      _ = _ := by simp
  have low : 2*(∑ j ∈ Finset.range 399, |x j| * (2:ℤ)^64) < radix-1 :=
    lt_of_le_of_lt (mul_le_mul_of_nonneg_left hs (by decide)) (by decide)
  have eq := shift_product (Finset.range 399) 156 132 x (fun j ↦ 132-j/3)
    (fun j ↦ f (j%3)) ((2:ℤ)^64) (by decide) (fun j _ ↦ Nat.sub_le _ _)
    (fun j _ t _ ↦ (hf (j%3) (by omega)).1 t) low
  rw [interleaved x f hf] at eq
  unfold convolution
  have key : (((1 : ℕ) <<< (256*132) : ℕ) : ℤ) = radix^132 := by decide +kernel
  dsimp only
  rw [key]
  exact eq

end EdenPrice.Lanes
#print axioms EdenPrice.Lanes.convolution_eq
