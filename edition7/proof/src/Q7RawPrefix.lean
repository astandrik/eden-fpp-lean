import Q7RawSlots

/-! The low orientation. Every advance contributing from the high row
is paid once. At displacement d there is no repair on this side. -/
namespace EdenQuad.Raw
open Paid Finset
set_option autoImplicit false
set_option maxRecDepth 15000
set_option maxHeartbeats 2500000
set_option exponentiation.threshold 300000

def move (m k : ℕ) (z : ℤ) (s : Fin 4) (r : ℕ) : ℤ :=
  if 4*k ≤ r ∧ r < 4*k+60 then fieldA (destination m (k-1)) (z-k) s (r-4*k) else 0

def frontSeries (d m n : ℕ) (z : ℤ) (s : Fin 4) : ℕ → ℕ → ℤ
  | 0, _ => 0
  | k+1, r => frontSeries d m n z s k r +
      if taken d n (k+1) then move m (k+1) z s r else 0

def packedFace (d m n : ℕ) (z : ℤ) (s : Fin 4) (r : ℕ) : ℤ :=
  fieldE m z s r + frontSeries d m n z s d r - (many d n:ℤ) * fieldA m z s r

variable {c : Cache} {d m n k : ℕ} {z : ℤ} {s : Fin 4}

def GoodE (c : Cache) := ∀ m, m ≤ 3 → EndTable m (c.E m)
def GoodA (c : Cache) := ∀ m, m ≤ 3 → StepTable m (c.A m)

theorem prefix_word (steps : GoodA c) (d m n : ℕ) (z : ℤ) (s : Fin 4)
    (k : ℕ) (le : k≤16) :
    ticksWord c.A d m n z s k = narrow 132 (frontSeries d m n z s k) := by
  induction k with
  | zero =>
    change 0 = narrow 132 (fun _ ↦ 0)
    exact (narrow_zero _).symm
  | succ k ih =>
    have eq : frontSeries d m n z s (k+1) = fun r ↦ frontSeries d m n z s k r +
        if taken d n (k+1) then move m (k+1) z s r else 0 := rfl
    rw [ticksWord,eq,narrow_add,ih (by omega)]
    by_cases yes : taken d n (k+1)
    · have valid := steps (destination m k) (by unfold destination; split_ifs <;> omega)
      simp only [if_pos yes]
      rw [adjust_eq valid,narrow_move (k+1) _ le]
      rfl
    · simp only [if_neg yes,narrow_zero]

theorem zero_extended (m : ℕ) (z : ℤ) (s : Fin 4) :
    narrow 60 (fieldA m z s) = narrow 132 (fieldA m z s) := by
  apply sum_subset (range_mono (by decide))
  intro k _ low
  rw [fieldA_zero (by rw [mem_range] at low; omega),zero_mul]

theorem packed_eq (ends : GoodE c) (steps : GoodA c)
    (hd : d≤16) (hm : m ≤ 3) (l : -29≤z) :
    prefixLine (c.E m) c.A d m n z s = narrow 132 (packedFace d m n z s) := by
  unfold prefixLine packedFace
  rw [end_eq (ends m hm) z s l,prefix_word steps _ _ _ _ _ _ hd,
    adjust_eq (steps m hm),zero_extended,narrow_sub,narrow_add,narrow_scale]

theorem move_bound (m k : ℕ) (_le : k≤16) (z : ℤ) (s : Fin 4)
    (hz : -29 ≤ z ∧ z ≤ 55) (r : ℕ) (hi : r<132) :
    |move m k z s r| ≤ 1048*fd01 := by
  unfold move
  split
  · exact chargeA_bound _ _ (by omega) (by omega)
  · rw [abs_zero]
    decide +kernel

theorem prefix_bound (d m n : ℕ) (z : ℤ) (s : Fin 4)
    (hz : -29 ≤ z ∧ z ≤ 55) (r : ℕ) (hi : r<132) (k : ℕ) (le : k≤16) :
    |frontSeries d m n z s k r| ≤ (k:ℤ)*(1048*fd01) := by
  induction k with
  | zero => simp [frontSeries]
  | succ k ih =>
    rw [frontSeries,Nat.cast_succ,add_mul,one_mul]
    refine (abs_add_le _ _).trans (add_le_add (ih (by omega)) ?_)
    split
    · exact move_bound _ _ le _ _ hz r hi
    · rw [abs_zero]; decide +kernel

theorem packed_bound (hd : d≤16) (hz : -29 ≤ z ∧ z ≤ 55)
    (s : Fin 4) (r : ℕ) (hi : r<132) :
    |packedFace d m n z s r| < 2^376 := by
  have size : 0 ≤ 1048*fd01 := by decide +kernel
  have counted (k : ℕ) : count d n k ≤ k := by
    induction k with
    | zero => exact le_rfl
    | succ k ih => rw [count]; split <;> omega
  have len : (many d n:ℤ) ≤ 16 := by unfold many; have := counted d; omega
  have a := chargeE_bound m (x:=z) s (by omega) hi
  have b := (prefix_bound d m n z s hz r hi d hd).trans
    (mul_le_mul_of_nonneg_right (by omega : (d:ℤ)≤16) size)
  have c := mul_le_mul len (chargeA_bound m (x:=z) s (by omega) hi)
    (abs_nonneg _) (show (0:ℤ)≤16 by decide)
  unfold packedFace
  refine (abs_sub _ _).trans_lt ?_
  rw [abs_mul,abs_of_nonneg (Int.natCast_nonneg _)]
  exact (add_le_add ((abs_add_le _ _).trans (add_le_add a b)) c).trans_lt (by decide +kernel)

end EdenQuad.Raw
#print axioms EdenQuad.Raw.packed_eq
#print axioms EdenQuad.Raw.packed_bound
