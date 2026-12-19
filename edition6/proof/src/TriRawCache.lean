import TriRawE0
import TriRawE1
import TriRawE2
import TriRawA0
import TriRawA1
import TriRawA2
import TriRawR0
import TriRawR1
import TriRawR2
import TriRawV0
import TriRawV1
import TriRawV2
import TriRawV3
import TriRawV4
import TriRawV5

/-! Shared rows, with separate certificates for every array. -/
namespace EdenTri.Raw
set_option autoImplicit false
set_option maxHeartbeats 2500000
set_option maxRecDepth 10000

def cache : Cache where
  E m := if m=0 then cacheE0 else if m=1 then cacheE1 else cacheE2
  A m := if m=0 then cacheA0 else if m=1 then cacheA1 else cacheA2
  R n := if n=0 then cacheR0 else if n=1 then cacheR1 else cacheR2
  V n := if n=0 then cacheV0 else if n=1 then cacheV1 else if n=2 then cacheV2 else
    if n=3 then cacheV3 else if n=4 then cacheV4 else cacheV5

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
    - 2^66 * (rep 23:ℤ)

def packed (d m n : ℕ) (x : ℤ) (s t : Fin 4) : ℤ :=
  let u := pieces (laneWord cache d m n x s) t
  u 0 + 2^256*u 1 + 2^512*u 2

end EdenTri.Raw
#check EdenTri.Raw.packed
#print axioms EdenTri.Raw.pass_check
#print axioms EdenTri.Raw.combine_check
