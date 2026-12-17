import FastLookup01

/-! At levels 23 and above the whole outer row samples only translates at level 14
and above. Three words therefore suffice for the last 147 horizontal positions. -/
namespace EdenForty.Packed
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 16000

def advance (x y : ℤ) : ℤ := radix^(3*(x-y).toNat)

theorem upper_lookup (v : ℕ → ℤ) (x : ℤ) (s : Fin 4) (hx : 14 ≤ x) :
    get v (some (x,s)) ≡ highFactor x * v (index 14 s) [ZMOD period] := by
  rw [get, if_neg (by omega)]
  split
  · have e : x = 14 := by omega
    rw [e, highFactor, sub_self, Int.toNat_zero, mul_zero, pow_zero, one_mul]
  · exact Int.mod_modEq _ _

theorem upper_move (v : ℕ → ℤ) (x y t : ℤ) (s : Fin 4) (hy : 23 ≤ y)
    (he : y ≤ x) (ht : -9 ≤ t) :
    get v (some (x+t,s)) ≡ advance x y * get v (some (y+t,s)) [ZMOD period] := by
  have h := upper_lookup v (x+t) s (by omega)
  have e : highFactor (x+t) = advance x y * highFactor (y+t) := by
    rw [highFactor, highFactor, advance, ← pow_add]
    congr 1
    omega
  rw [e, mul_assoc] at h
  exact h.trans ((upper_lookup v (y+t) s (by omega)).mul_left _).symm

theorem upper_row (v : ℕ → ℤ) (x y : ℤ) (s : Fin 4) (hy : 23 ≤ y) (he : y ≤ x) :
    run 0 (some (x,s)) (get v) ≡ advance x y * run 0 (some (y,s)) (get v) [ZMOD period] := by
  unfold run
  rw [inc01_raw_high 0 x s (by omega), inc01_raw_high 0 y s (by omega),
    row_shift, row_shift, ← (row_linear _).mul]
  apply row_congr
  intro p hp
  exact upper_move v x y p.2.1 p.2.2 hy he (Join.free_span s p hp).1

def atHigh (v : ℕ → ℤ) (x : ℤ) (c : ℕ) :=
  impulseZ01 (fun p ↦ run 0 p (get v)) x c

theorem high_shift (v : ℕ → ℤ) (x : ℤ) (c : ℕ) (hx : 23 ≤ x) :
    atHigh v x c ≡ advance x 23 * atHigh v 23 c [ZMOD period] := by
  have h0 (s) := upper_row v x 23 s le_rfl hx
  have h1 (s) := upper_row v (x+1) (23+1) s (by omega) (by omega)
  have e : advance (x+1) (23+1) = advance x 23 := by
    rw [advance, advance, add_sub_add_right_eq_sub]
  simp only [e] at h1
  unfold atHigh impulseZ01
  split
  · unfold weightZ01
    rw [mul_sub, mul_add, mul_add]
    exact ((h0 0).add (h0 1)).sub ((h1 0).add (h1 1))
  split
  · rw [mul_sub]
    exact (h0 1).sub (h0 0)
  · rw [mul_sub]
    exact (h0 3).sub (h0 2)

end EdenForty.Packed
#print axioms EdenForty.Packed.high_shift
