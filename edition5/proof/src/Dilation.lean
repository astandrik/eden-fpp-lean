/- Binary splitting of packed rows. Each pass doubles the number of groups and
   keeps the first w positions of each new group of s bits. -/
namespace Dilation
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

def mask (s w : Nat) : Nat → Nat
 | 0 => (1 <<< w)-1
 | n+1 => let x := mask s w n; x ||| (x <<< (s*2^n))

theorem slot_lt {s t x y : Nat} (hs : x < s) :
    s*t+x < s*y ↔ t < y := by
  constructor
  · intro h
    by_cases q : t < y
    · exact q
    have := Nat.mul_le_mul_left s (Nat.le_of_not_lt q)
    omega
  · intro h
    have e := Nat.mul_le_mul_left s h
    change s*(t+1) ≤ s*y at e
    rw [Nat.mul_succ] at e
    omega

theorem mask_bit (s w d q i : Nat) (hi : i < s) (hw : w ≤ s) :
    (mask s w d).testBit (s*q+i) = decide (q < 2^d ∧ i < w) := by
  induction d generalizing q with
  | zero =>
    rw [mask,Nat.shiftLeft_eq,Nat.one_mul,Nat.testBit_two_pow_sub_one]
    apply decide_eq_decide.mpr
    have q1 : s*q+i < s*1 ↔ q < 1 := slot_lt hi
    by_cases qz : q=0
    · simp [qz]
    · rw [Nat.pow_zero]
      omega
  | succ n ih =>
    simp only [mask,Nat.testBit_or,Nat.testBit_shiftLeft]
    rw [ih q,Nat.pow_succ]
    by_cases small : q < 2^n
    · have e : s*q+i < s*2^n := (slot_lt hi).2 small
      simp [small,show ¬s*q+i≥s*2^n by omega,show q<2^n*2 by omega]
    · have e : s*q+i ≥ s*2^n := Nat.le_of_not_lt (fun a => small ((slot_lt hi).1 a))
      have less : s*2^n ≤ s*q := Nat.mul_le_mul_left _ (Nat.le_of_not_lt small)
      rw [show s*q+i-s*2^n=s*(q-2^n)+i by rw [Nat.mul_sub];omega,ih]
      simp [small,e,show q-2^n<2^n ↔ q<2^n*2 by omega]

def fits (s w n v x : Nat) : Prop :=
  ∀ q i, i < s → x.testBit (s*q+i) = if q < n ∧ i < w then v.testBit (w*q+i) else false

def spread (s w d x : Nat) := (x ||| (x <<< (s-w))) &&& mask s w (d+1)

theorem advance {s w d v x : Nat} (gap : 2*w ≤ s) (pos : 0 < w)
    (h : fits (2*s) (2*w) (2^d) v x) :
    fits s w (2^(d+1)) v (spread s w d x) := by
  intro q i hi
  rw [spread,Nat.testBit_and,mask_bit _ _ _ _ _ hi (by omega)]
  by_cases valid : q < 2^(d+1) ∧ i < w
  · rw [if_pos valid,decide_eq_true valid,Bool.and_true,Nat.testBit_or,Nat.testBit_shiftLeft]
    rw [Nat.pow_succ] at valid
    obtain ⟨a,ha⟩ : ∃ a, q=2*a ∨ q=2*a+1 := ⟨q/2, by omega⟩
    rcases ha with ha|ha
    · subst q
      rw [show s*(2*a)+i=2*s*a+i by rw [Nat.mul_left_comm,Nat.mul_assoc],
          show w*(2*a)+i=2*w*a+i by rw [Nat.mul_left_comm,Nat.mul_assoc],
          h a i (by omega),if_pos (by omega)]
      cases a with
      | zero => simp [show ¬i≥s-w by omega]
      | succ k =>
        have e : 2*s*(k+1)+i-(s-w)=2*s*k+(s+w+i) := by rw [Nat.mul_succ];omega
        rw [e,h k (s+w+i) (by omega),if_neg (by omega)]
        simp
    · subst q
      have e : s*(2*a+1)+i=2*s*a+(s+i) := by
        rw [Nat.mul_succ, Nat.mul_left_comm s 2, Nat.mul_assoc];omega
      have f : w*(2*a+1)+i=2*w*a+(w+i) := by
        rw [Nat.mul_succ, Nat.mul_left_comm w 2, Nat.mul_assoc];omega
      rw [e,f,h a (s+i) (by omega),if_neg (by omega),
          show 2*s*a+(s+i)-(s-w)=2*s*a+(w+i) by omega,
          h a (w+i) (by omega),if_pos (by omega),decide_eq_true (by omega)]
      rfl
  · simp [valid]

def inflate : Nat → Nat → Nat
 | 0,_ => 0
 | n+1,v => v % 2^256 + inflate n (v/2^256) * (2^1920)

theorem inflate_digit (n v : Nat) : fits 1920 256 n v (inflate n v) := by
  intro q i hi
  induction n generalizing q v with
  | zero => simp [inflate]
  | succ n ih =>
    rw [inflate,Nat.add_comm,Nat.mul_comm,Nat.testBit_two_pow_mul_add _ (by
        exact Nat.lt_trans (Nat.mod_lt v (by decide : 0 < 2^256)) (by decide))]
    cases q with
    | zero =>
      rw [Nat.mul_zero,Nat.zero_add,if_pos hi,Nat.testBit_mod_two_pow]
      by_cases h : i < 256 <;> simp [h]
    | succ q =>
      rw [Nat.mul_succ,if_neg (by omega),show 1920*q+1920+i-1920=1920*q+i by omega,
          ih,Nat.testBit_div_two_pow,Nat.mul_succ,show 256*q+256+i=256*q+i+256 by omega]
      simp

def fast (n v : Nat) : Nat :=
  let x := v % (1 <<< (256*n))
  let x := spread 245760 32768 0 x
  let x := spread 122880 16384 1 x
  let x := spread 61440 8192 2 x
  let x := spread 30720 4096 3 x
  let x := spread 15360 2048 4 x
  let x := spread 7680 1024 5 x
  let x := spread 3840 512 6 x
  let x := spread 1920 256 7 x
  x

theorem fast_eq (n v : Nat) (hn : n ≤ 256) : fast n v = inflate n v := by
  let x := v % (1 <<< (256*n))
  have h0 : fits (2*245760) (2*32768) (2^0) x x := by
    intro q i h
    by_cases e : q<2^0 ∧ i<2*32768
    · rw [if_pos e,show q=0 by omega]
    · rw [if_neg e]
      unfold x
      rw [Nat.shiftLeft_eq,Nat.one_mul,Nat.testBit_mod_two_pow]
      simp [show ¬(2*245760*q+i < 256*n) by omega]
  have h1 := advance (s:=245760) (w:=32768) (d:=0) (by decide) (by decide) h0
  have h2 := advance (s:=122880) (w:=16384) (d:=1) (by decide) (by decide) h1
  have h3 := advance (s:=61440) (w:=8192) (d:=2) (by decide) (by decide) h2
  have h4 := advance (s:=30720) (w:=4096) (d:=3) (by decide) (by decide) h3
  have h5 := advance (s:=15360) (w:=2048) (d:=4) (by decide) (by decide) h4
  have h6 := advance (s:=7680) (w:=1024) (d:=5) (by decide) (by decide) h5
  have h7 := advance (s:=3840) (w:=512) (d:=6) (by decide) (by decide) h6
  have h8 := advance (s:=1920) (w:=256) (d:=7) (by decide) (by decide) h7
  apply Nat.eq_of_testBit_eq
  intro k
  obtain ⟨q,i,hi,rfl⟩ : ∃ q i : Nat, i < 1920 ∧ k=1920*q+i :=
    ⟨k/1920,k%1920,by omega,(Nat.div_add_mod k 1920).symm⟩
  rw [show (fast n v).testBit (1920*q+i) = _ from h8 q i hi,inflate_digit n v q i hi]
  unfold x
  rw [Nat.shiftLeft_eq,Nat.one_mul,Nat.testBit_mod_two_pow]
  by_cases k1 : q<n ∧ i<256
  · simp [k1,show q<2^8 ∧ i<256 by omega,show 256*q+i<256*n by omega]
  · by_cases k2 : q<2^8 ∧ i<256
    · rw [if_neg k1,if_pos k2,decide_eq_false (show ¬256*q+i<256*n by omega)]
      rfl
    · rw [if_neg k1,if_neg k2]

#print axioms fast_eq
end Dilation
