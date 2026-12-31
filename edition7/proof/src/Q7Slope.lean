import Q7TCashLaw
import Q7TTransmit

/-! Every one-step increase of the comparison price has an explicit reserve.
The tails inherit this lower bound from their exact geometric identities. -/
noncomputable section
namespace EdenQuad.Slope
open Cash Paid
set_option autoImplicit false
set_option maxHeartbeats 3200000

def jump (s t : Fin 4) (x : ℤ) :=
  Cash.price false s t (x+1) - Cash.price false s t x

theorem window (s t : Fin 4) {x : ℤ} (lo : -72 ≤ x) (hi : x < 72) :
    rho^x.natAbs / 1000 ≤ jump s t x := by
  let i : Fin 144 := ⟨(x+72).toNat,by omega⟩
  have e : (i.val:ℤ)-72=x := by dsimp [i];omega
  have h := Cash.stride s t i
  dsimp only at h
  rw [e] at h
  have z : (denom:ℝ) ≤ ((code false s t (x+1):ℝ) - code false s t x)*1000 := by
    exact_mod_cast h
  have r := pow_le_one₀ small.1.le small.2.le (n:=x.natAbs)
  rw [jump,Cash.inside false s t _ (by omega) (by omega),Cash.inside false s t x lo hi.le,
    tab,tab,← sub_div,div_le_div_iff₀ (by norm_num) dp]
  exact (mul_le_of_le_one_left dp.le r).trans z

theorem lower (s t : Fin 4) (x : ℤ) : rho^x.natAbs/1000 ≤ jump s t x := by
  by_cases up : 71 < x
  · suffices ∀ n : ℕ, rho^((71:ℤ)+n).natAbs/1000 ≤ jump s t (71+n) by
      simpa only [show 71+((x-71).toNat:ℤ)=x by omega] using this (x-71).toNat
    intro n
    induction n with
    | zero => exact window s t (by norm_num) (by norm_num)
    | succ n ih =>
      have e (y : ℤ) (hy : 71 ≤ y) :
          jump s t (y+1) = jump s t y * rho := by
        unfold jump
        linarith only [right_step false s t y (by change 27 ≤ y;omega),
          right_step false s t (y+1) (by change 27 ≤ y+1;omega)]
      rw [Int.natCast_succ,← add_assoc,e _ (by omega),
        show ((71:ℤ)+n+1).natAbs=((71:ℤ)+n).natAbs+1 by omega,pow_succ]
      linarith only [mul_le_mul_of_nonneg_right ih small.1.le]
  by_cases low : x < -72
  · suffices ∀ n : ℕ, rho^((-72:ℤ)-n).natAbs/1000 ≤ jump s t (-72-n) by
      simpa only [show -72-((-72-x).toNat:ℤ)=x by omega] using this (-72-x).toNat
    intro n
    induction n with
    | zero => exact window s t (by norm_num) (by norm_num)
    | succ n ih =>
      have e (y : ℤ) (hy : y ≤ -72) :
          jump s t (y-1) = jump s t y * rho := by
        have a := left_step false s t (y+1) (by change y+1 ≤ -27;omega)
        rw [add_sub_cancel_right] at a
        rw [jump,jump,sub_add_cancel]
        linarith only [a,left_step false s t y (by change y ≤ -27;omega)]
      rw [Int.natCast_succ,← sub_sub,e _ (by omega),
        show ((-72:ℤ)-n-1).natAbs=((-72:ℤ)-n).natAbs+1 by omega,pow_succ]
      linarith only [mul_le_mul_of_nonneg_right ih small.1.le]
  exact window s t (by omega) (by omega)

end EdenQuad.Slope
#print axioms EdenQuad.Slope.lower
