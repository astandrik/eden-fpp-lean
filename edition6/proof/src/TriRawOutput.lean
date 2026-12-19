import TriRawExtract

/-! Exact row layout requested by the projection verifier. Each row has 69
160-bit lanes with a 2^66 offset. The k-th lane corresponds to y=k-29. -/
namespace EdenTri.Raw
open Paid Finset
set_option autoImplicit false
set_option maxRecDepth 24000
set_option maxHeartbeats 220000
set_option exponentiation.threshold 350000

def cell160 (w : ℕ) (t : Fin 4) (j : Fin 3) : ℕ :=
  (w >>> (768*(69*t.val+23*j.val))) % 2^(768*23)

def shrink : ℕ → ℕ → ℕ
  | 0,_ => 0
  | k+1,u => (u % 2^768) + (shrink k (u >>> 768) <<< 480)

def weave (w : ℕ) (t : Fin 4) : ℕ :=
  shrink 23 (cell160 w t 0) + (shrink 23 (cell160 w t 1) <<< 160) +
    (shrink 23 (cell160 w t 2) <<< 320)

def inputX (d i : ℕ) : ℤ := ((i/4:ℕ):ℤ)-d-29

def biased (d m n i : ℕ) : ℕ :=
  (takeHigh 276 (biasWord 276 (laneWord cache d m n (inputX d i) (tag i)))).toNat

def row160 (d m n i : ℕ) (t : Fin 4) : ℕ :=
  weave (biased d m n i) t

def digit (k w : ℕ) : ℕ := (w >>> (160*k)) % 2^160

def repr (width n : ℕ) (f : ℕ → ℕ) : ℕ :=
  ∑ k ∈ range n, f k * 2^(width*k)

theorem repr_join (w a b : ℕ) (f : ℕ → ℕ) :
    repr w (a+b) f = repr w a f + 2^(w*a)*repr w b (fun k ↦ f (a+k)) := by
  rw [repr,sum_range_add,repr,repr,mul_sum]
  apply congrArg (_ + ·)
  apply sum_congr rfl
  intro k _
  rw [Nat.mul_add,pow_add]
  ring

theorem repr_head (w n : ℕ) (f : ℕ → ℕ) :
    repr w (n+1) f = f 0 + 2^w*repr w n (fun j ↦ f (j+1)) := by
  rw [Nat.add_comm,repr_join]
  simp only [repr,sum_range_one,Nat.mul_zero,pow_zero,Nat.mul_one,Nat.add_comm 1]

theorem repr_bound (w n : ℕ) (f : ℕ → ℕ) (h : ∀ k<n, f k < 2^w) :
    repr w n f < 2^(w*n) := by
  induction n with
  | zero => simp [repr]
  | succ n ih =>
    rw [repr,sum_range_succ,Nat.mul_succ,pow_add]
    have a := ih (fun k hk ↦ h k (by omega))
    have b := Nat.mul_le_mul_right (2^(w*n)) (Nat.succ_le_of_lt (h n (by omega)))
    unfold repr at a
    rw [Nat.succ_mul,mul_comm (2^w)] at b
    omega

theorem repr_digit (n : ℕ) (f : ℕ → ℕ) (h : ∀ k<n, f k < 2^160)
    (k : ℕ) (hk : k<n) : digit k (repr 160 n f) = f k := by
  suffices aux : ∀ (a b : ℕ) (g : ℕ → ℕ),
      (∀ t<b, g t < 2^160) → a<b → digit a (repr 160 b g) = g a from aux k n f h hk
  intro a
  induction a with
  | zero =>
    intro b g hg len
    cases b with
    | zero => omega
    | succ b =>
      rw [repr_head,digit,Nat.mul_zero,Nat.shiftRight_zero,Nat.add_mul_mod_self_left,
        Nat.mod_eq_of_lt (hg 0 len)]
  | succ a ih =>
    intro b g hg len
    cases b with
    | zero => omega
    | succ b =>
      rw [repr_head,digit,Nat.shiftRight_eq_div_pow,Nat.mul_succ,pow_add,
        mul_comm (2^(160*a)),← Nat.div_div_eq_div_mul,Nat.add_mul_div_left _ _ (by decide),
        Nat.div_eq_of_lt (hg 0 (by omega)),zero_add]
      have step := ih b (fun t ↦ g (t+1)) (fun t ht ↦ hg _ (by omega)) (by omega)
      rw [digit,Nat.shiftRight_eq_div_pow] at step
      exact step

theorem repr_wide (n : ℕ) (f : ℕ → ℤ) (h : ∀ i<n, 0 ≤ f i) :
    (wide n f).toNat = repr 768 n (fun i ↦ (f i).toNat) := by
  have eq : ((repr 768 n (fun i ↦ (f i).toNat):ℕ):ℤ) = wide n f := by
    unfold repr wide
    rw [Nat.cast_sum]
    apply sum_congr rfl
    intro i hi
    rw [Int.natCast_mul,Int.toNat_of_nonneg (h _ (mem_range.mp hi))]
    push_cast
    rfl
  rw [← eq,Int.toNat_natCast]

theorem shrink_eq (n : ℕ) (f : ℕ → ℕ) (h : ∀ i<n, f i < 2^768) :
    shrink n (repr 768 n f) = repr 480 n f := by
  induction n generalizing f with
  | zero => rw [repr,repr,sum_range_zero,sum_range_zero]; rfl
  | succ n ih =>
    have shr (u : ℕ) : shrink (n+1) u = (u % 2^768) + (shrink n (u >>> 768) <<< 480) := by rfl
    rw [repr_head,shr,Nat.add_mul_mod_self_left,Nat.shiftRight_eq_div_pow,
        Nat.add_mul_div_left _ _ (by decide),Nat.mod_eq_of_lt (h 0 (by omega)),
        Nat.div_eq_of_lt (h 0 (by omega)),zero_add,ih _ (fun k hk ↦ h _ (by omega)),
        Nat.shiftLeft_eq,repr_head,mul_comm]

theorem join160 (n : ℕ) (f : ℕ → ℕ) :
    repr 480 n (fun k ↦ f (3*k)) + (repr 480 n (fun k ↦ f (3*k+1)) <<< 160) +
      (repr 480 n (fun k ↦ f (3*k+2)) <<< 320) = repr 160 (3*n) f := by
  simp only [Nat.shiftLeft_eq]
  induction n with
  | zero => simp [repr]
  | succ n ih =>
    unfold repr at ih ⊢
    rw [show 3*(n+1)=3*n+1+1+1 by omega]
    conv_rhs => rw [sum_range_succ,sum_range_succ,sum_range_succ]
    rw [← ih]
    rw [sum_range_succ,sum_range_succ (f:=fun k ↦ f (3*k+1)*2^(480*k)),
      sum_range_succ (f:=fun k ↦ f (3*k+2)*2^(480*k))]
    rw [show 160*(3*n+1+1)=480*n+320 by omega,
      show 160*(3*n+1)=480*n+160 by omega,show 160*(3*n)=480*n by omega,
      pow_add,pow_add]
    ring

end EdenTri.Raw
#print axioms EdenTri.Raw.repr_bound
#print axioms EdenTri.Raw.repr_digit
#print axioms EdenTri.Raw.shrink_eq
#print axioms EdenTri.Raw.join160
