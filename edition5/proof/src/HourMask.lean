/- A closed multiplication spreads up to 156 mask bits over 256-bit digits. -/
set_option autoImplicit false
set_option maxHeartbeats 800000
set_option maxRecDepth 30000
set_option exponentiation.threshold 1000000
namespace HourMask

def pack (w : Nat) : Nat → (Nat → Nat) → Nat
  | 0, _ => 0
  | n+1, f => 2^w * pack w n (fun i => f (i+1)) + f 0

theorem pack_bit {w : Nat} (n : Nat) (f : Nat → Nat) (b : ∀ i, f i < 2^w)
    (q r : Nat) (hr : r < w) :
    (pack w n f).testBit (w*q+r) = if q < n then (f q).testBit r else false := by
  induction n generalizing q f with
  | zero => simp [pack]
  | succ n ih =>
    rw [pack, Nat.testBit_two_pow_mul_add _ (b 0)]
    cases q with
    | zero => simp [hr]
    | succ q =>
      rw [Nat.mul_succ,if_neg (by omega),show w*q + w + r - w = w*q + r by omega]
      rw [ih _ (fun i => b (i+1)) q]
      simp

theorem scale (w n m : Nat) :
    pack w n (fun _ => m) = m * pack w n (fun _ => 1) := by
  induction n with
  | zero => simp [pack]
  | succ n ih =>
    simp only [pack,ih,Nat.mul_add,Nat.mul_one]
    rw [Nat.mul_left_comm]

def unitBit (m k : Nat) : Nat := if m.testBit k then 1 else 0

theorem mask_eq (m : Nat) :
    ((m%2^156)*pack 255 156 (fun _ => 1)) &&& pack 256 156 (fun _ => 1) =
    pack 256 156 (unitBit m) := by
  rw [← scale]
  apply Nat.eq_of_testBit_eq
  intro i
  obtain ⟨q,r,hr,rfl⟩ : ∃ q r : Nat, r < 256 ∧ i = 256*q+r :=
    ⟨i/256,i%256,by omega,(Nat.div_add_mod i 256).symm⟩
  have hb (j : Nat) : unitBit m j < 2^256 := by unfold unitBit; split <;> decide
  rw [Nat.testBit_and,pack_bit _ _ (fun _ => by decide) q r hr, pack_bit _ _ hb q r hr]
  by_cases h : q < 156
  · rw [if_pos h, if_pos h]
    by_cases e : r = 0
    · subst r
      have hm (j : Nat) : m % 2^156 < 2^255 :=
        Nat.lt_trans (Nat.mod_lt m (by decide : 0 < 2^156)) (by decide)
      rw [show 256*q + 0 = 255*q+q by omega,pack_bit _ _ hm q q (by omega),if_pos h,
        Nat.testBit_mod_two_pow]
      cases hx : m.testBit q <;> simp [h,unitBit,hx]
    · unfold unitBit
      have hz : (1:Nat).testBit r = false := Nat.testBit_lt_two_pow (Nat.one_lt_two_pow (by omega))
      split <;> simp [hz]
  · simp [h]

def magic : Nat := (((1:Nat) <<< (255*156))-1) / (((1:Nat) <<< 255)-1)
def lanes : Nat := (((1:Nat) <<< (256*156))-1) / (((1:Nat) <<< 256)-1)
def combined (m : Nat) : Nat := ((m%2^156)*magic) &&& lanes

theorem magic_value : pack 255 156 (fun _ => 1) = magic := by decide +kernel
theorem lanes_value : pack 256 156 (fun _ => 1) = lanes := by decide +kernel
theorem combined_eq (m : Nat) : combined m = pack 256 156 (unitBit m) := by
  rw [combined,←magic_value,←lanes_value,mask_eq]

#print axioms combined_eq
end HourMask
