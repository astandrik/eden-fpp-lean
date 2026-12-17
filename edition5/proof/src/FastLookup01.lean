import FastCore01

/-! Only 105 input types for the forward and reverse curves. All larger thresholds
are shifts of the freely translated value at 14. -/
namespace EdenForty.Packed
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 14000

theorem row_shift (i : ℤ) (r : Row01) (f : Signal) :
    row (shiftRow01 i r) f = row r (fun a ↦ f (shiftAtm01 i a)) := by
  induction r with
  | nil => rfl
  | cons p r ih =>
    simp only [shiftRow01, List.map_cons, row, score01, shiftAtm01, Option.map_some] at ih ⊢
    rw [ih]

def highFactor (x : ℤ) : ℤ := radix^(3*(x-14).toNat)

theorem moved_high (x y : ℤ) (hx : 14 ≤ x) (hy : -9 ≤ y) (w : ℤ) :
    moved (x+y) w = highFactor x * moved (14+y) w := by
  unfold moved highFactor
  rw [show 3*(x+y+2).toNat = 3*(x-14).toNat + 3*(14+y+2).toNat by omega,
    pow_add, mul_assoc]

theorem fwd_high (l : Seeds) (x : ℤ) (s : Fin 4) (hx : 14 ≤ x) :
    fwd l (some (x,s)) ≡ highFactor x * fwd l (some (14,s)) [ZMOD period] := by
  unfold fwd run
  rw [inc01_raw_high 0 x s (by omega), inc01_raw_high 0 14 s (by decide),
    row_shift, row_shift, ← (row_linear _).mul]
  apply row_congr
  intro p hp
  have h := Join.free_span s p hp
  change moved (x+p.2.1) (l p.2.2) % period ≡
    highFactor x * (moved (14+p.2.1) (l p.2.2) % period) [ZMOD period]
  rw [moved_high x p.2.1 hx h.1]
  exact (Int.mod_modEq _ _).trans ((Int.mod_modEq _ _).mul_left _).symm

theorem back_high_eq (l r : Seeds) (x : ℤ) (s : Fin 4) (hx : 14 ≤ x) :
    back l r (some (x,s)) = fwd r (some (x,s)) := by
  have c : correction01 0 (some (x,s)) = fun _ ↦ 0 := by
    have h : slot01 0 (some (x,s)) = 101 := by
      rw [slot01, if_neg (by omega), if_pos (by omega)]
    funext a
    simp [correction01, h]
  unfold back fwd run skew
  rw [inc01_raw_high 1 x s (by omega), inc01_raw_high 0 x s (by omega),
    c, (total_linear _).zero, sub_self, mul_zero, sub_zero, zero_add]

theorem back_high (l r : Seeds) (x : ℤ) (s : Fin 4) (hx : 14 ≤ x) :
    back l r (some (x,s)) ≡ highFactor x * back l r (some (14,s)) [ZMOD period] := by
  rw [back_high_eq l r x s hx, back_high_eq l r 14 s le_rfl]
  exact fwd_high r x s hx

theorem fwd_low (l : Seeds) (x : ℤ) (s : Fin 4) (hx : x < -11) :
    fwd l (some (x,s)) = fwd l none := by
  unfold fwd run
  rw [inc01_raw_low 0 x s (by omega)]

theorem back_low (l r : Seeds) (x : ℤ) (s : Fin 4) (hx : x < -11) :
    back l r (some (x,s)) = back l r none := by
  have h : slot01 0 (some (x,s)) = slot01 0 none := by
    change slot01 0 (some (x,s)) = 0
    rw [slot01, if_pos (by omega)]
  have c : correction01 0 (some (x,s)) = correction01 0 none := by
    funext a
    simp only [correction01, h]
  unfold back fwd run skew
  rw [inc01_raw_low 1 x s (by omega), inc01_raw_low 0 x s (by omega), c]

def index (x : ℤ) (s : Fin 4) : ℕ := 1+4*(x+11).toNat+s.val

def get (data : ℕ → ℤ) : Signal
  | none => data 0
  | some (x,s) =>
    if x < -11 then data 0
    else if x ≤ 14 then data (index x s)
    else (highFactor x * data (index 14 s)) % period

def arg (k : ℕ) : Atm :=
  if k = 0 then none else some ((((k-1)/4 : ℕ) : ℤ)-11, ⟨(k-1)%4, by omega⟩)

theorem arg_index (x : ℤ) (s : Fin 4) (hx : -11 ≤ x) :
    arg (index x s) = some (x,s) := by
  unfold arg index
  rw [if_neg (by omega)]
  congr 2
  · omega
  · apply Fin.ext
    dsimp
    omega

theorem get_correct (f : Signal) (data : ℕ → ℤ)
    (low : ∀ x s, x < -11 → f (some (x,s)) = f none)
    (high : ∀ x s, 14 ≤ x → f (some (x,s)) ≡ highFactor x*f (some (14,s)) [ZMOD period])
    (small : ∀ k < 105, f (arg k) ≡ data k [ZMOD period]) (a : Atm) :
    f a ≡ get data a [ZMOD period] := by
  have empty : f none ≡ data 0 [ZMOD period] := small 0 (by decide)
  have bounded (x : ℤ) (s : Fin 4) (lo : -11 ≤ x) (hi : x ≤ 14) :
      f (some (x,s)) ≡ data (index x s) [ZMOD period] := by
    have h := small (index x s) (by unfold index; omega)
    rw [arg_index x s lo] at h
    exact h
  rcases a with _ | ⟨x,s⟩
  · exact empty
  rw [get]
  split
  · rename_i h
    rw [low x s h]
    exact empty
  · split
    · exact bounded x s (by omega) (by omega)
    · exact (high x s (by omega)).trans
        (((bounded 14 s (by decide) le_rfl).mul_left _).trans (Int.mod_modEq _ _).symm)

end EdenForty.Packed
#print axioms EdenForty.Packed.get_correct
