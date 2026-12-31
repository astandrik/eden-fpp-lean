import Q7RawExtract

/-! Exact row layout requested by the projection verifier. Each row has 69
256-bit lanes with a 2^95 offset. The k-th lane corresponds to y=k-29. -/
namespace EdenQuad.Raw
open Paid Finset
set_option autoImplicit false
set_option maxRecDepth 24000
set_option maxHeartbeats 220000
set_option exponentiation.threshold 350000

def cell256 (w : ℕ) (t : Fin 4) (j : Fin 3) : ℕ :=
  (w >>> (768*(69*t.val+23*j.val))) % 2^(768*23)

def weave (w : ℕ) (t : Fin 4) : ℕ :=
  (cell256 w t 0) + ((cell256 w t 1) <<< 256) +
    ((cell256 w t 2) <<< 512)

def biased (d m n i : ℕ) : ℕ :=
  (takeHigh 276 (biasWord 276 (laneWord cache d m n (inputX d i) (tag i)))).toNat

def row256 (d m n i : ℕ) (t : Fin 4) : ℕ :=
  weave (biased d m n i) t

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

theorem join256 (n : ℕ) (f : ℕ → ℕ) :
    repr 768 n (fun k ↦ f (3*k)) + (repr 768 n (fun k ↦ f (3*k+1)) <<< 256) +
      (repr 768 n (fun k ↦ f (3*k+2)) <<< 512) = repr 256 (3*n) f := by
  simp only [Nat.shiftLeft_eq]
  induction n with
  | zero => simp [repr]
  | succ n ih =>
    unfold repr at ih ⊢
    rw [show 3*(n+1)=3*n+1+1+1 by omega]
    conv_rhs => rw [sum_range_succ,sum_range_succ,sum_range_succ]
    rw [← ih]
    rw [sum_range_succ,sum_range_succ (f:=fun k ↦ f (3*k+1)*2^(768*k)),
      sum_range_succ (f:=fun k ↦ f (3*k+2)*2^(768*k))]
    rw [show 256*(3*n+1+1)=768*n+512 by omega,
      show 256*(3*n+1)=768*n+256 by omega,show 256*(3*n)=768*n by omega,
      pow_add,pow_add]
    ring

end EdenQuad.Raw
#print axioms EdenQuad.Raw.repr_bound


#print axioms EdenQuad.Raw.join256
