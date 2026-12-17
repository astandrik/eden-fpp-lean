import HourPrice
import PriceData2

namespace EdenPrice
open Lanes
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 1000000
def pieces_matrixRows2 : List (List Triple) := [rowGroup2_0, rowGroup2_1, rowGroup2_2, rowGroup2_3, rowGroup2_4, rowGroup2_5, rowGroup2_6, rowGroup2_7, rowGroup2_8, rowGroup2_9, rowGroup2_10, rowGroup2_11, rowGroup2_12, rowGroup2_13, rowGroup2_14, rowGroup2_15, rowGroup2_16]
def fast_matrixRows2 (i : Nat) : Triple :=
  (HourChunk.read pieces_matrixRows2 i).getD ⟨0,0,0⟩
theorem fast_matrixRows2_eq : fast_matrixRows2 = fromRows matrixRows2 := by
  have full : HourChunk.blocks pieces_matrixRows2 = true := by decide +kernel
  have hh : pieces_matrixRows2.flatten = matrixRows2 := by
    simp only [pieces_matrixRows2, List.flatten_cons, List.flatten_nil, List.append_nil, List.append_assoc, matrixRows2]
  rw [← hh]
  exact (HourChunk.list_eq pieces_matrixRows2 full ⟨0,0,0⟩).symm

#print axioms fast_matrixRows2_eq
end EdenPrice
