import NextWDirect
import NextWRowsProof
import NextWDirectEq0
import NextWDirectEq1
import NextWDirectEq2
import NextWDirectEq3
import NextWDirectEq4
import NextWDirectEq5
import NextWDirectEq6
import NextWDirectEq7
namespace Memo897.NextW
open Arithmetic897 Accelerate897
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

theorem direct_correct : Correct directW := by
  intro v hv i hl hh f hf
  have h := sparse_correct v hv i hl hh f hf
  refine Eq.trans ?_ h
  by_cases h0 : v = 0
  · subst v
    exact direct_row0 i f
  by_cases h1 : v = 1
  · subst v
    exact direct_row1 i f
  by_cases h2 : v = 2
  · subst v
    exact direct_row2 i f
  by_cases h3 : v = 3
  · subst v
    exact direct_row3 i f
  by_cases h4 : v = 4
  · subst v
    exact direct_row4 i f
  by_cases h5 : v = 5
  · subst v
    exact direct_row5 i f
  by_cases h6 : v = 6
  · subst v
    exact direct_row6 i f
  have last : v = 7 := by omega
  subst v
  exact direct_row7 i f

theorem slabDirect_eq : slabDirect = slab := run_original directW direct_correct

theorem batchDirect_eq : batchDirect = batch := batch_original directW direct_correct

#print axioms direct_correct
#print axioms slabDirect_eq
#print axioms batchDirect_eq
end Memo897.NextW
