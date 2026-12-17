import HourPrice
import PriceData3

namespace EdenPrice
open Lanes
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 1000000
def pieces_matrixRows3 : List (List Triple) := [rowGroup3_0, rowGroup3_1, rowGroup3_2, rowGroup3_3, rowGroup3_4, rowGroup3_5, rowGroup3_6, rowGroup3_7, rowGroup3_8, rowGroup3_9, rowGroup3_10, rowGroup3_11, rowGroup3_12, rowGroup3_13, rowGroup3_14, rowGroup3_15, rowGroup3_16]
def fast_matrixRows3 (i : Nat) : Triple :=
  (HourChunk.read pieces_matrixRows3 i).getD ⟨0,0,0⟩
theorem fast_matrixRows3_eq : fast_matrixRows3 = fromRows matrixRows3 := by
  have full : HourChunk.blocks pieces_matrixRows3 = true := by decide +kernel
  have hh : pieces_matrixRows3.flatten = matrixRows3 := by
    simp only [pieces_matrixRows3, List.flatten_cons, List.flatten_nil, List.append_nil, List.append_assoc, matrixRows3]
  rw [← hh]
  exact (HourChunk.list_eq pieces_matrixRows3 full ⟨0,0,0⟩).symm

#print axioms fast_matrixRows3_eq
end EdenPrice
