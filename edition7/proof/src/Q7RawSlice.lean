import Q7RawWord

/-! Removing the lower 600 bits of all 768-bit lanes in one operation.
The precondition bounds every unrounded signed coefficient individually. -/
namespace EdenQuad.Raw
open Finset
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 5000000
set_option exponentiation.threshold 300000

theorem clear_head {n : ℕ} (x y : ℤ) (mag : |x| < 2^767)
    (ok : clear (n+1) (x + 2^768*y) = true) :
    (0 ≤ x ∧ x < 2^696) ∧ clear n y = true := by
  obtain ⟨first,rest⟩ := mask_bounds n 696 (by decide)
  rw [clear,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at ok
  have lo := congrArg (fun z : ℕ ↦ z % 2^768) ok.2
  rw [Nat.and_mod_two_pow,first] at lo
  have hi := congrArg (fun z : ℕ ↦ z / 2^768) ok.2
  rw [Nat.and_div_two_pow,rest] at hi
  have hw : (x + 2^768*y).toNat % 2^768 ≤ 2^696-1 :=
    le_trans (le_of_eq lo.symm) Nat.and_le_right
  have ht : 0 ≤ x ∧ x < 2^696 ∧ 0 ≤ y ∧ (x+2^768*y).toNat / 2^768 = y.toNat := by
    have h := abs_lt.mp mag
    have non := ok.1
    omega
  rw [ht.2.2.2] at hi
  rw [clear,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq]
  exact ⟨⟨ht.1,ht.2.1⟩,ht.2.2.1,hi⟩

theorem extract_nat (n x y : ℕ) (hx : x < 2^696) :
    ((x + 2^768*y) >>> 600 &&& mask (n+1) 96) =
      x / 2^600 + 2^768 * (y >>> 600 &&& mask n 96) := by
  obtain ⟨first,rest⟩ := mask_bounds n 96 (by decide)
  have e : (x+2^768*y) >>> 600 = x/2^600 + 2^168*y := by
    rw [Nat.shiftRight_eq_div_pow,show (2:ℕ)^768 = 2^600*2^168 by decide,
      mul_assoc,Nat.add_mul_div_left _ _ (by decide)]
  have h : x / 2^600 < 2^96 := by omega
  have lower : ((x + 2^768*y) >>> 600 &&& mask (n+1) 96) % 2^768 = x / 2^600 := by
    rw [Nat.and_mod_two_pow,first,Nat.and_two_pow_sub_one_eq_mod,
      Nat.mod_mod_of_dvd _ (by decide : (2:ℕ)^96 ∣ 2^768),
      e,show (2:ℕ)^168 = 2^96 * 2^72 by decide,mul_assoc,
      Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt h]
  have upper : ((x + 2^768*y) >>> 600 &&& mask (n+1) 96) / 2^768 =
      y >>> 600 &&& mask n 96 := by
    rw [Nat.and_div_two_pow,rest]
    have eq : (x+2^768*y) >>> 600 / 2^768 = y >>> 600 := by
      rw [Nat.shiftRight_eq_div_pow,Nat.shiftRight_eq_div_pow,Nat.div_div_eq_div_mul,
        mul_comm ((2:ℕ)^600),← Nat.div_div_eq_div_mul,
        Nat.add_mul_div_left _ _ (by decide),Nat.div_eq_of_lt (by omega : x<2^768),zero_add]
    rw [eq]
  exact (Nat.mod_add_div _ ((2:ℕ)^768)).symm.trans (by rw [lower,upper])

theorem take_high_head (n : ℕ) (x y : ℤ) (hx : 0 ≤ x) (h : x < 2^696) (hy : 0 ≤ y) :
    takeHigh (n+1) (x+2^768*y) = x/2^600 + 2^768*takeHigh n y := by
  rw [takeHigh,takeHigh,Int.toNat_add hx (mul_nonneg (by decide) hy),
      Int.toNat_mul (by decide) hy,show ((2:ℤ)^768).toNat = 2^768 by decide,
      extract_nat n _ y.toNat (by omega)]
  rw [Int.natCast_add,Int.natCast_mul,Int.natCast_ediv,Int.toNat_of_nonneg hx]
  push_cast
  rfl

theorem read_word (n : ℕ) (f : ℕ → ℤ)
    (mag : ∀ i < n, |f i| < 2^767) (ok : clear n (wide n f) = true) :
    (∀ i<n, 0 ≤ f i ∧ f i < 2^696) ∧
    takeHigh n (wide n f) = wide n (fun i ↦ f i / 2^600) := by
  induction n generalizing f with
  | zero => simp [takeHigh,wide]
  | succ n ih =>
    rw [wide_head] at ok ⊢
    obtain ⟨first,rest⟩ := clear_head _ _ (mag 0 (by omega)) ok
    have pos : 0 ≤ wide n (fun j ↦ f (j+1)) := by
      have z := rest
      rw [clear,Bool.and_eq_true,decide_eq_true_eq] at z
      exact z.1
    have more := ih (fun j ↦ f (j+1)) (fun j hj ↦ mag _ (by omega)) rest
    constructor
    · intro i hi
      cases i with
      | zero => exact first
      | succ i => exact more.1 _ (by omega)
    · rw [take_high_head _ _ _ first.1 first.2 pos,more.2,wide_head]

theorem rounded_word (n : ℕ) (f : ℕ → ℤ) (mag : ∀ i<n, |f i| < 2^580)
    (ok : clear n (biasWord n (wide n f)) = true) :
    (∀ i<n, |rounding (f i)| ≤ 2^95) ∧
      takeHigh n (biasWord n (wide n f)) - 2^95 * (rep n:ℤ) =
        wide n (fun i ↦ rounding (f i)) := by
  rw [shift_grid] at ok ⊢
  have g := read_word n (fun i ↦ shifted (f i)) (fun i hi ↦ shifted_over _ (mag i hi)) ok
  constructor
  · intro i hi
    have h := g.1 i hi
    have e := shifted_eq (f i)
    rw [abs_le]
    omega
  · rw [g.2]
    simp_rw [shifted_eq]
    rw [wide_sum,wide_const,add_sub_cancel_right]

end EdenQuad.Raw
#print axioms EdenQuad.Raw.clear_head
#print axioms EdenQuad.Raw.extract_nat
#print axioms EdenQuad.Raw.rounded_word
