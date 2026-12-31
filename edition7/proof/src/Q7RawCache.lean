import Q7RawE0
import Q7RawE1
import Q7RawE2
import Q7RawE3
import Q7RawA0
import Q7RawA1
import Q7RawA2
import Q7RawA3
import Q7RawR0
import Q7RawR1
import Q7RawR2
import Q7RawR3
import Q7RawV0
import Q7RawV1
import Q7RawV2
import Q7RawV3
import Q7RawV4
import Q7RawV5
import Q7RawV6
import Q7RawV7

/-! Shared rows, with separate certificates for every array. -/
namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxHeartbeats 2500000
set_option maxRecDepth 10000

def cache : Cache where
  E m := if m=0 then cacheE0 else if m=1 then cacheE1 else if m=2 then cacheE2 else cacheE3
  A m := if m=0 then cacheA0 else if m=1 then cacheA1 else if m=2 then cacheA2 else cacheA3
  R m := if m=0 then cacheR0 else if m=1 then cacheR1 else if m=2 then cacheR2 else cacheR3
  V m := if m=0 then cacheV0 else if m=1 then cacheV1 else if m=2 then cacheV2 else if m=3 then cacheV3 else if m=4 then cacheV4 else if m=5 then cacheV5 else if m=6 then cacheV6 else cacheV7

def Passed (d m n : ℕ) := ∀ i < 4*(d+69), check cache d m n i = true

theorem pass_check {d m n k : ℕ} (ok : checked cache d m n 0 k = true)
    (steps : k = 4*(d+69)) : Passed d m n := by
  intro j lt
  have h := List.all_eq_true.mp ok j
  exact h (by simp [steps,lt])

theorem combine_check {d m n first x y : ℕ}
    (left : checked cache d m n first x = true)
    (right : checked cache d m n (first+x) y = true) :
    checked cache d m n first (x+y) = true := by
  rw [checked,← List.range'_append,List.all_append,Bool.and_eq_true,one_mul]
  exact ⟨left,right⟩

def pieces (w : ℤ) (t : Fin 4) (j : Fin 3) : ℤ :=
  (((takeHigh 276 (biasWord 276 w)).toNat >>> (768*(69*t.val+23*j.val))) % 2^(768*23) : ℕ)
    - 2^95 * (rep 23:ℤ)

def packed (d m n : ℕ) (x : ℤ) (s t : Fin 4) : ℤ :=
  let u := pieces (laneWord cache d m n x s) t
  u 0 + 2^256*u 1 + 2^512*u 2

end EdenQuad.Raw
#check EdenQuad.Raw.packed
#print axioms EdenQuad.Raw.pass_check
#print axioms EdenQuad.Raw.combine_check
