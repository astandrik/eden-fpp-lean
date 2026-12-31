import PortSide7
import W7Projection

/-! Exact aggregation of the two integer signals when every atom with nonzero
mass fits the full window. No positivity or profile support is assumed separately. -/
namespace Port7
open Finset Signed1329
set_option autoImplicit false

open Marked1329 in
private theorem exact_projection (d n : ℕ) (h : exactWindow d n) :
    projected (localRow n 0) d n = (M : ℝ) • localSignal n (height n) := by
  rw [proj_recover _ _ h.1, ← synth78]
  refine sum_congr rfl fun k hk ↦ ?_
  by_cases hz : atomMass n k = 0
  · simp only [hz, Int.cast_zero, zero_smul]
  obtain ⟨lo, hi⟩ := h.2 k (mem_range.mp hk) hz
  rw [if_pos hi, rawAtom]
  have lev : level (Signed1329.slot n k) = height n + (((k / 3 : ℕ) : ℤ) - 3) := by
    unfold level Signed1329.slot
    unfold location at *
    omega
  have chan : tag (Signed1329.slot n k) = tag k := by
    unfold tag Signed1329.slot
    unfold location at *
    omega
  rw [lev, chan, show (localRow n 0).h = 0 from rfl, zero_add]

open Marked1329 in
private theorem raw_matches (n : ℕ) :
    Matches 0 (B * (D * stepUnit)) (rawIn n) (localSignal n (height n)) := by
  intro i
  rw [mul_zero, add_zero]
  exact (g_eq (localRow n (height n)) (threshold n) (mark n)).atLevel i

open Marked1329 in
private theorem mix_matches (d n : ℕ) (a : ℕ → Vec) (t : ℝ) (op : Op)
    (e : ∀ j : ℕ, Matches 0 t (a j) (op (rawAtom (localRow n 0) j))) :
    Matches 0 t (mix (nx d) (Signed1329.weight d n) a)
      (op (projected (localRow n 0) d n)) := by
  intro i
  simp only [mix, Int.cast_sum, projected, order, map_sum, map_smul, sum_apply, Pi.smul_apply,
    smul_eq_mul, mul_sum]
  refine sum_congr rfl fun j _ ↦ ?_
  rw [Int.cast_mul, e j i]
  ring

open Marked1329 in
private theorem cast_factor : (factor : ℝ) = 6 * D^2 := by
  simp only [factor, Int.cast_mul, Int.cast_ofNat, Int.cast_pow, D_cast]

/-- The weighted raw atoms reconstruct the exterior output with its integer scale. -/
theorem mix_orig (d n : ℕ) (h : exactWindow d n) :
    mix (nx d) (weight d n) orig = fun i ↦ factor * rawIn n i := by
  have e := mix_matches d n orig Marked1329.D LinearMap.id
    (fun j ↦ Marked1329.orig_eq 0 (level j) (tag j))
  funext i
  apply Int.cast_injective (α := ℝ)
  rw [e i, LinearMap.id_apply, exact_projection d n h, Pi.smul_apply, smul_eq_mul, Marked1329.M_eq,
    Int.cast_mul, cast_factor, raw_matches n i]
  ring

/-- The convolved atoms have the same aggregate scale after applying the walk. -/
theorem mix_inc (d n : ℕ) (h : exactWindow d n) :
    mix (nx d) (weight d n) inc = fun i ↦ factor * Arithmetic1329.kernel (rawIn n) i := by
  have e := mix_matches d n inc (Marked1329.D * Marked1329.stepUnit) Marked1329.P
    (fun j ↦ Marked1329.input_eq 0 (level j) (tag j))
  funext i
  apply Int.cast_injective (α := ℝ)
  rw [e i, exact_projection d n h, map_smul, Pi.smul_apply, smul_eq_mul, Marked1329.M_eq,
    Int.cast_mul, cast_factor, (raw_matches n).P i]
  ring

#check mix_orig
#check mix_inc
#print axioms mix_orig
#print axioms mix_inc
end Port7
