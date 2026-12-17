import PriceShapes
import TemplateData01

/-! Entrywise rational enclosure of the exact G01 templates by the shared
PriceShapes dyadic centers and radii. -/

namespace EdenForty
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 90000000

theorem template01_round (k : Fin 88) (u : Fin 69) :
    |EdenPrice.scaleT * templateCell01 k.val u.val -
      EdenPrice.denom^2 * EdenPrice.g01.mid k.val u.val| ≤
    EdenPrice.denom^2 * EdenPrice.g01.rad k.val u.val := by
  revert k u
  decide +kernel

theorem template01_placed (k : Fin 88) (h lo : ℤ) (i : ℕ) :
    |EdenPrice.scaleT * template01 k h (lo + ((i/3 : ℕ) : ℤ)) (i%3) -
      EdenPrice.denom^2 * EdenPrice.placed EdenPrice.g01.mid EdenPrice.scaleT lo h k.val i| ≤
    EdenPrice.denom^2 * EdenPrice.placed EdenPrice.g01.rad 0 lo h k.val i := by
  unfold template01 EdenPrice.placed
  simp only
  split
  · simp
  · split
    · split <;> norm_num [EdenPrice.scaleT, EdenPrice.denom]
    · let u : Fin 69 := ⟨3 * (lo + ((i/3 : ℕ) : ℤ) - h + 14).toNat + i%3, by omega⟩
      exact template01_round k u

theorem template01_fits (k : Fin 88) (h lo : ℤ) (n : ℕ) (x : ℕ → ℤ)
    (ex : ∀ i < 3*n, x i = template01 k h (lo + ((i/3 : ℕ) : ℤ)) (i%3)) :
    EdenPrice.Fits EdenPrice.g01 lo n x := by
  by_cases outside : lo+(n:ℤ)+13 < h
  · left
    intro i hi
    rw [ex i hi, template01, if_pos (by omega)]
  · right
    refine ⟨max h (lo-9), k.val, by omega, by omega, k.isLt, ?_⟩
    intro i hi
    rw [ex i hi]
    by_cases left : lo-9 ≤ h
    · rw [max_eq_left left]
      exact template01_placed k h lo i
    · have tail (z : ℤ) (hz : z ≤ lo-9) :
          template01 k z (lo + ((i/3 : ℕ) : ℤ)) (i%3) =
            if i%3 = 0 then 10^52 else 0 := by
        rw [template01, if_neg (by omega), if_pos (by omega)]
      have e := (tail h (by omega)).trans (tail (lo-9) le_rfl).symm
      rw [max_eq_right (by omega), e]
      exact template01_placed k (lo-9) lo i

end EdenForty

#print axioms EdenForty.template01_round
#print axioms EdenForty.template01_placed
#print axioms EdenForty.template01_fits
