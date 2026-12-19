import TriRawFit

/-! Validate every digit of each external 61-bit-offset word with one
mask and one offset addition. A mask failure is never ignored. -/
namespace EdenTri.Raw
open Finset
set_option autoImplicit false
set_option maxRecDepth 24000
set_option maxHeartbeats 3000000
set_option exponentiation.threshold 350000

def repeatLane : ℕ → ℕ → ℕ
  | 0,_ => 0
  | n+1,a => a + (repeatLane n a <<< 160)

def fitWord (received : ℕ) (expected : ℕ) : Bool :=
  ((received &&& repeatLane 69 (2^62-1)) == received) &&
  (received + repeatLane 69 (2^66-2^61) == expected)

def fitLine (d m n i : ℕ) (f : Fin 4 → ℕ) : Bool :=
  let high := biased d m n i
  (fitWord (f 0) (weave high 0) && fitWord (f 1) (weave high 1)) &&
  (fitWord (f 2) (weave high 2) && fitWord (f 3) (weave high 3))

def fitRange (d m n : ℕ) (xs : List (Fin 4 → ℕ)) (start size : ℕ) : Bool :=
  (List.range' start size).all (fun i ↦ fitLine d m n i (xs.getD i (fun _ ↦ 0)))

theorem fit_append {d m n a x y : ℕ} {xs : List (Fin 4 → ℕ)}
    (first : fitRange d m n xs a x = true) (second : fitRange d m n xs (a+x) y = true) :
    fitRange d m n xs a (x+y) = true := by
  rw [fitRange,← List.range'_append,List.all_append,Bool.and_eq_true,one_mul]
  exact ⟨first,second⟩

end EdenTri.Raw
#print axioms EdenTri.Raw.fit_append
