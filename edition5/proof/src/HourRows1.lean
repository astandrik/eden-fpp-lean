import HourPrice
import PriceData1

namespace EdenPrice
open Lanes
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 1000000
def pieces_matrixRows1 : List (List Triple) := [rowGroup1_0, rowGroup1_1, rowGroup1_2, rowGroup1_3, rowGroup1_4, rowGroup1_5, rowGroup1_6, rowGroup1_7, rowGroup1_8, rowGroup1_9, rowGroup1_10, rowGroup1_11, rowGroup1_12, rowGroup1_13, rowGroup1_14, rowGroup1_15, rowGroup1_16]
def fast_matrixRows1 (i : Nat) : Triple :=
  (HourChunk.read pieces_matrixRows1 i).getD ⟨0,0,0⟩
theorem fast_matrixRows1_eq : fast_matrixRows1 = fromRows matrixRows1 := by
  have full : HourChunk.blocks pieces_matrixRows1 = true := by decide +kernel
  have hh : pieces_matrixRows1.flatten = matrixRows1 := by
    simp only [pieces_matrixRows1, List.flatten_cons, List.flatten_nil, List.append_nil, List.append_assoc, matrixRows1]
  rw [← hh]
  exact (HourChunk.list_eq pieces_matrixRows1 full ⟨0,0,0⟩).symm

#print axioms fast_matrixRows1_eq
end EdenPrice
