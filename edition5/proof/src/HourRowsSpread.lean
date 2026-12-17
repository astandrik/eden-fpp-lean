import HourPrice
import PriceSpread16

namespace EdenPrice
open Lanes
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 1000000
def pieces_centerRows16 : List (List Triple) := [center16Part0, center16Part1, center16Part2, center16Part3, center16Part4, center16Part5, center16Part6, center16Part7, center16Part8, center16Part9, center16Part10, center16Part11, center16Part12, center16Part13, center16Part14, center16Part15, center16Part16, center16Part17, center16Part18]
def fast_centerRows16 (i : Nat) : Triple :=
  (HourChunk.read pieces_centerRows16 i).getD ⟨0,0,0⟩
theorem fast_centerRows16_eq : fast_centerRows16 = fromRows centerRows16 := by
  have full : HourChunk.blocks pieces_centerRows16 = true := by decide +kernel
  have hh : pieces_centerRows16.flatten = centerRows16 := by
    simp only [pieces_centerRows16, List.flatten_cons, List.flatten_nil, List.append_nil, List.append_assoc, centerRows16]
  rw [← hh]
  exact (HourChunk.list_eq pieces_centerRows16 full ⟨0,0,0⟩).symm

#print axioms fast_centerRows16_eq

def pieces_deltaRows16 : List (List Triple) := [delta16Part0, delta16Part1, delta16Part2, delta16Part3, delta16Part4, delta16Part5, delta16Part6, delta16Part7, delta16Part8, delta16Part9, delta16Part10, delta16Part11, delta16Part12, delta16Part13, delta16Part14, delta16Part15, delta16Part16, delta16Part17, delta16Part18]
def fast_deltaRows16 (i : Nat) : Triple :=
  (HourChunk.read pieces_deltaRows16 i).getD ⟨0,0,0⟩
theorem fast_deltaRows16_eq : fast_deltaRows16 = fromRows deltaRows16 := by
  have full : HourChunk.blocks pieces_deltaRows16 = true := by decide +kernel
  have hh : pieces_deltaRows16.flatten = deltaRows16 := by
    simp only [pieces_deltaRows16, List.flatten_cons, List.flatten_nil, List.append_nil, List.append_assoc, deltaRows16]
  rw [← hh]
  exact (HourChunk.list_eq pieces_deltaRows16 full ⟨0,0,0⟩).symm

#print axioms fast_deltaRows16_eq
end EdenPrice
