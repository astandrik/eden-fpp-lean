import Q7TriHead
import Q7TriRate
import Q7TiltMinor

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice
theorem last14Read0 : (payLast14x00 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 0 := by decide +kernel
theorem last14Read1 : (payLast14x01 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 1 := by decide +kernel
theorem last14Read2 : (payLast14x02 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 2 := by decide +kernel
theorem last14Read3 : (payLast14x03 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 3 := by decide +kernel
theorem last14Read4 : (payLast14x04 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 4 := by decide +kernel
theorem last14Read5 : (payLast14x05 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 5 := by decide +kernel
theorem last14Read6 : (payLast14x06 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 6 := by decide +kernel
theorem last14Read7 : (payLast14x07 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 7 := by decide +kernel
theorem last14Read8 : (payLast14x08 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 8 := by decide +kernel
theorem last14Read9 : (payLast14x09 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 9 := by decide +kernel
theorem last14Read10 : (payLast14x10 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 10 := by decide +kernel
theorem last14Read11 : (payLast14x11 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 11 := by decide +kernel
theorem last14Read12 : (payLast14x12 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 12 := by decide +kernel
theorem last14Read13 : (payLast14x13 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 13 := by decide +kernel
theorem last14Read14 : (payLast14x14 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 14 := by decide +kernel
theorem last14Read15 : (payLast14x15 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 15 := by decide +kernel
theorem last14Read16 : (payLast14x16 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 16 := by decide +kernel
theorem last14Read17 : (payLast14x17 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 17 := by decide +kernel
theorem last14Read18 : (payLast14x18 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 18 := by decide +kernel
theorem last14Read19 : (payLast14x19 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 19 := by decide +kernel
theorem last14Read20 : (payLast14x20 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 20 := by decide +kernel
theorem last14Read21 : (payLast14x21 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 21 := by decide +kernel
theorem last14Read22 : (payLast14x22 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 22 := by decide +kernel
theorem last14Read23 : (payLast14x23 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 23 := by decide +kernel
theorem last14Read24 : (payLast14x24 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 24 := by decide +kernel
theorem last14Read25 : (payLast14x25 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(14:ℤ)))) 25 := by decide +kernel

theorem last14 : End Tilt.tilt (-(14:ℤ)) payLast14 := by
  unfold End payLast14
  refine fuse_head _ _ (by decide +kernel) ?_
  intro i
  fin_cases i
  · exact last14Read0
  · exact last14Read1
  · exact last14Read2
  · exact last14Read3
  · exact last14Read4
  · exact last14Read5
  · exact last14Read6
  · exact last14Read7
  · exact last14Read8
  · exact last14Read9
  · exact last14Read10
  · exact last14Read11
  · exact last14Read12
  · exact last14Read13
  · exact last14Read14
  · exact last14Read15
  · exact last14Read16
  · exact last14Read17
  · exact last14Read18
  · exact last14Read19
  · exact last14Read20
  · exact last14Read21
  · exact last14Read22
  · exact last14Read23
  · exact last14Read24
  · exact last14Read25

end EdenQuad.Tri
#print axioms EdenQuad.Tri.last14
