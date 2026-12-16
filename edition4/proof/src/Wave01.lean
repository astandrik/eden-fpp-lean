import PackOperator01

/-! A common boundary at −2 lets a translated join or current use a single seed word. -/
namespace EdenForty.Packed
open Finset
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 5000000

def period : ℤ := radix^399

theorem poly_last (f : Signal) :
    H f = poly (-61) 132 f + radix^396 * total (pulse 71) f := by
  rw [H_eq, poly, poly, pulse_eq, show 3*133=3*132+3 by decide, sum_range_add, mul_sum]
  congr 1
  refine sum_congr rfl fun j _ ↦ ?_
  have eq : diffZ01 (-61) (3*132+j) f = diffZ01 71 j f := by
    rw [diffZ01, diffZ01, show (3*132+j)%3 = j%3 by omega,
      show (-61 : ℤ) + ↑((3*132+j)/3) = 71 + ↑(j/3) by omega]
  rw [eq, pow_add]
  change _ * (radix^396 * radix^j) = _
  ring

theorem wave (f g : Signal) (c z : ℤ)
    (tr : ∀ y t, g (some (y+1,t)) = f (some (y,t)) + c)
    (lo : ∀ y t, y ≤ -60 → g (some (y,t)) = z) :
    H g ≡ radix^3 * H f [ZMOD period] := by
  have shift (y : ℤ) (m : ℕ) : impulseZ01 g (y+1) m = impulseZ01 f y m := by
    unfold impulseZ01
    split_ifs <;> simp only [weightZ01, tr] <;> ring
  have left : total (pulse (-61)) g = 0 := by
    simp only [pulse, total, lo (-61) _ (by decide), lo (-61+1) _ (by decide)]
    ring
  have eq : poly (-60) 132 g = poly (-61) 132 f := by
    refine sum_congr rfl fun j _ ↦ ?_
    rw [diffZ01, diffZ01, show (-60 : ℤ) + ↑(j/3) = -61 + ↑(j/3) + 1 by omega, shift]
  have hg : H g = radix^3 * poly (-61) 132 f := by
    rw [H_eq]
    change poly (-61) (132+1) g = _
    rw [poly_next, left, zero_add, show (-61 : ℤ)+1 = -60 by decide, eq]
  rw [hg, poly_last f, Int.modEq_iff_dvd]
  refine ⟨total (pulse 71) f, ?_⟩
  rw [period, show 399=3+396 by decide, pow_add]
  ring

def moved (x : ℤ) (w : ℤ) : ℤ := radix^(3*(x+2).toNat)*w

theorem translate (u : ℤ → Signal) (x : ℤ) (hx : -2 ≤ x)
    (next : ∀ y : ℤ, -2 ≤ y → H (u (y+1)) ≡ radix^3 * H (u y) [ZMOD period]) :
    H (u x) ≡ moved x (H (u (-2))) [ZMOD period] := by
  have all (n : ℕ) :
      H (u (-2+n)) ≡ radix^(3*n)*H (u (-2)) [ZMOD period] := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Nat.cast_succ, ← add_assoc (-2 : ℤ), show 3*(n+1)=3+3*n by omega, pow_add,
        mul_assoc]
      exact (next (-2+n) (by omega)).trans (ih.mul_left _)
  have r := all (x+2).toNat
  rw [show (-2 : ℤ)+↑(x+2).toNat=x by omega] at r
  exact r

theorem move_phi (x : ℤ) (s : Fin 4) (hx : -2 ≤ x) :
    phi H (some (x,s)) ≡ moved x (phi H (some (-2,s))) [ZMOD period] := by
  apply translate (fun t ↦ joinInt01 (some (t,s))) x hx
  intro u hu
  apply wave _ _ joinDen01 ((u+1)*joinDen01)
  · intro y t
    simp only [joinInt01]
    rw [show max (u+1) (y+1) = max u y + 1 by omega, add_sub_add_right_eq_sub]
    ring
  · intro y t hy
    rw [Join.int_symm]
    exact Join.int_far y (u+1) t s (by omega)

theorem move_psi (x : ℤ) (s : Fin 4) (hx : -2 ≤ x) :
    psi H (some (x,s)) ≡ moved x (psi H (some (-2,s))) [ZMOD period] := by
  apply translate (fun t ↦ fluxInt01 (some (t,s))) x hx
  intro u hu
  apply wave _ _ 0 (-fluxCap01)
  · intro y t
    simp only [fluxInt01, add_lt_add_iff_right, add_sub_add_right_eq_sub, add_zero]
  · intro y t hy
    rw [fluxInt01, if_pos (by omega), topFlux01, if_pos (by omega)]

end EdenForty.Packed
#print axioms EdenForty.Packed.move_phi
#print axioms EdenForty.Packed.move_psi
