import NextWRows
import NextWTransfer
import NextWCheck0
import NextWCheck1
import NextWCheck2
import NextWCheck3
import NextWCheck4
import NextWCheck5
import NextWCheck6
import NextWCheck7
namespace Memo897.NextW
open Arithmetic897 Accelerate897
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem checked_all (v : Nat) (hv : v < 8) : checkBand wTable v 0 78 = true := by
  by_cases h0 : v = 0
  · subst v
    exact checked_0
  by_cases h1 : v = 1
  · subst v
    exact checked_1
  by_cases h2 : v = 2
  · subst v
    exact checked_2
  by_cases h3 : v = 3
  · subst v
    exact checked_3
  by_cases h4 : v = 4
  · subst v
    exact checked_4
  by_cases h5 : v = 5
  · subst v
    exact checked_5
  by_cases h6 : v = 6
  · subst v
    exact checked_6
  have last : v = 7 := by omega
  subst v
  exact checked_7

theorem sparse_correct : Correct sparseW :=
  fun v hv => full_band wTable v hv (checked_all v hv)

theorem slabRows_eq : slabRows = slab := run_original sparseW sparse_correct

theorem batchRows_eq : batchRows = batch := batch_original sparseW sparse_correct

#print axioms sparse_correct
#print axioms slabRows_eq
#print axioms batchRows_eq
end Memo897.NextW
