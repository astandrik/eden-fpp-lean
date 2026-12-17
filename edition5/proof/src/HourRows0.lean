import HourPrice
import PriceData0

namespace EdenPrice
open Lanes
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 1000000
def pieces_matrixRows0 : List (List Triple) := [rowGroup0_0, rowGroup0_1, rowGroup0_2, rowGroup0_3, rowGroup0_4, rowGroup0_5, rowGroup0_6, rowGroup0_7, rowGroup0_8, rowGroup0_9, rowGroup0_10, rowGroup0_11, rowGroup0_12, rowGroup0_13, rowGroup0_14, rowGroup0_15, rowGroup0_16]
def fast_matrixRows0 (i : Nat) : Triple :=
  (HourChunk.read pieces_matrixRows0 i).getD ⟨0,0,0⟩
theorem fast_matrixRows0_eq : fast_matrixRows0 = fromRows matrixRows0 := by
  have full : HourChunk.blocks pieces_matrixRows0 = true := by decide +kernel
  have hh : pieces_matrixRows0.flatten = matrixRows0 := by
    simp only [pieces_matrixRows0, List.flatten_cons, List.flatten_nil, List.append_nil, List.append_assoc, matrixRows0]
  rw [← hh]
  exact (HourChunk.list_eq pieces_matrixRows0 full ⟨0,0,0⟩).symm

#print axioms fast_matrixRows0_eq
end EdenPrice
