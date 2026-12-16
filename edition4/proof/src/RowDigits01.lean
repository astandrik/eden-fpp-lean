import RowTarget01
import SmallDecode

/-! Signed 640-bit lanes. A representative modulo the total capacity is
sufficient, even if the representative itself is negative. -/
namespace EdenForty.Packed
open Finset EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 3500000
set_option maxRecDepth 14000
set_option exponentiation.threshold 1000

def repeat640 (n : ℕ) : ℕ :=
  (((1 : ℕ) <<< (640*n)) - 1) / (2^640-1)

def ok640 (n : ℕ) (z : ℤ) : Bool :=
  let u := (z % radix^n).toNat
  (u &&& ((2^639-1)*repeat640 n)) == u

theorem repeat640_eq (n : ℕ) : repeat640 n = copies01 640 n := by
  have e : 2^(640*n) = 1+copies01 640 n * (2^640-1) := by
    induction n with
    | zero => simp [copies01]
    | succ n ih =>
      rw [Nat.mul_succ, pow_add, ih, copies01_head]
      generalize copies01 640 n = c
      norm_num
      ring
  rw [repeat640, Nat.shiftLeft_eq, one_mul, e, Nat.add_sub_cancel_left]
  exact Nat.mul_div_cancel _ (by decide)

theorem lane_unique (n : ℕ) (f g : ℕ → ℤ)
    (hf : ∀ i < n, |f i| < (2:ℤ)^639)
    (hg : ∀ i < n, 0 ≤ g i ∧ g i < (2:ℤ)^639)
    (h : packet01 640 n f ≡ packet01 640 n g [ZMOD radix^n]) :
    ∀ i < n, f i = g i := by
  induction n generalizing f g with
  | zero => simp
  | succ n ih =>
    rw [packet01_head, packet01_head, pow_succ'] at h
    obtain ⟨k,hk⟩ := Int.modEq_iff_add_fac.mp h
    let u := packet01 640 n (fun i ↦ f (i+1))
    let w := packet01 640 n (fun i ↦ g (i+1))
    change g 0 + radix*w = f 0 + radix*u + radix*radix^n*k at hk
    have z : g 0 - f 0 = radix*(u + radix^n*k - w) := by linarith only [hk]
    have eq : f 0 = g 0 := by
      have a := abs_lt.mp (hf 0 (by omega))
      have b := hg 0 (by omega)
      generalize u + radix^n*k - w = t at z
      norm_num [radix] at z a b
      omega
    have e : w = u + radix^n*k := by
      apply mul_left_cancel₀ (show radix ≠ 0 by decide)
      rw [eq] at hk
      linarith only [hk]
    intro i hi
    cases i with
    | zero => exact eq
    | succ i =>
      exact ih (fun t ↦ f (t+1)) (fun t ↦ g (t+1)) (fun j hj ↦ hf _ (by omega))
        (fun j hj ↦ hg _ (by omega)) (Int.modEq_iff_add_fac.mpr ⟨k,e⟩) i (by omega)

theorem ok640_nonneg (n : ℕ) (f : ℕ → ℤ) (z : ℤ)
    (mag : ∀ i < n, |f i| < (2:ℤ)^639)
    (repr : packet01 640 n f ≡ z [ZMOD radix^n]) (ok : ok640 n z = true) :
    ∀ i < n, 0 ≤ f i := by
  unfold ok640 at ok
  simp only [repeat640_eq, beq_iff_eq] at ok
  let u := (z % radix^n).toNat
  obtain ⟨e,h⟩ := bits01_decode 640 n (2^639-1) u (by decide) ok
  let g := fun i ↦ (digit01 640 u i : ℤ)
  have zpos : 0 ≤ z % radix^n := Int.emod_nonneg _ (by
    unfold radix
    positivity)
  have e' : z % radix^n = packet01 640 n g := (Int.toNat_of_nonneg zpos).symm.trans e
  have he : packet01 640 n f ≡ packet01 640 n g [ZMOD radix^n] := by
    rw [← e']
    exact repr.trans (Int.mod_modEq _ _).symm
  have hg (i : ℕ) (hi : i<n) : 0 ≤ g i ∧ g i < (2:ℤ)^639 := by
    have hu := h i hi
    have ht : digit01 640 u i < 2^639 := by omega
    unfold g
    exact ⟨by positivity, by exact_mod_cast ht⟩
  intro i hi
  rw [lane_unique n f g mag hg he i hi]
  exact (hg i hi).1

end EdenForty.Packed
#print axioms EdenForty.Packed.ok640_nonneg
