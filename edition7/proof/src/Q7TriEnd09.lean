import Q7TriHead
import Q7TriRate
import Q7TiltMinor

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice
theorem last09Read0 : (payLast09x00 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 0 := by decide +kernel
theorem last09Read1 : (payLast09x01 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 1 := by decide +kernel
theorem last09Read2 : (payLast09x02 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 2 := by decide +kernel
theorem last09Read3 : (payLast09x03 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 3 := by decide +kernel
theorem last09Read4 : (payLast09x04 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 4 := by decide +kernel
theorem last09Read5 : (payLast09x05 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 5 := by decide +kernel
theorem last09Read6 : (payLast09x06 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 6 := by decide +kernel
theorem last09Read7 : (payLast09x07 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 7 := by decide +kernel
theorem last09Read8 : (payLast09x08 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 8 := by decide +kernel
theorem last09Read9 : (payLast09x09 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 9 := by decide +kernel
theorem last09Read10 : (payLast09x10 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 10 := by decide +kernel
theorem last09Read11 : (payLast09x11 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 11 := by decide +kernel
theorem last09Read12 : (payLast09x12 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 12 := by decide +kernel
theorem last09Read13 : (payLast09x13 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 13 := by decide +kernel
theorem last09Read14 : (payLast09x14 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 14 := by decide +kernel
theorem last09Read15 : (payLast09x15 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 15 := by decide +kernel
theorem last09Read16 : (payLast09x16 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 16 := by decide +kernel
theorem last09Read17 : (payLast09x17 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 17 := by decide +kernel
theorem last09Read18 : (payLast09x18 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 18 := by decide +kernel
theorem last09Read19 : (payLast09x19 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 19 := by decide +kernel
theorem last09Read20 : (payLast09x20 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 20 := by decide +kernel
theorem last09Read21 : (payLast09x21 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 21 := by decide +kernel
theorem last09Read22 : (payLast09x22 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 22 := by decide +kernel
theorem last09Read23 : (payLast09x23 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 23 := by decide +kernel
theorem last09Read24 : (payLast09x24 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 24 := by decide +kernel
theorem last09Read25 : (payLast09x25 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(9:ℤ)))) 25 := by decide +kernel

theorem last09 : End Tilt.tilt (-(9:ℤ)) payLast09 := by
  unfold End payLast09
  refine fuse_head _ _ (by decide +kernel) ?_
  intro i
  fin_cases i
  · exact last09Read0
  · exact last09Read1
  · exact last09Read2
  · exact last09Read3
  · exact last09Read4
  · exact last09Read5
  · exact last09Read6
  · exact last09Read7
  · exact last09Read8
  · exact last09Read9
  · exact last09Read10
  · exact last09Read11
  · exact last09Read12
  · exact last09Read13
  · exact last09Read14
  · exact last09Read15
  · exact last09Read16
  · exact last09Read17
  · exact last09Read18
  · exact last09Read19
  · exact last09Read20
  · exact last09Read21
  · exact last09Read22
  · exact last09Read23
  · exact last09Read24
  · exact last09Read25

end EdenQuad.Tri
#print axioms EdenQuad.Tri.last09
