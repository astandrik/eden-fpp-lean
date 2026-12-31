import Q7TriHead
import Q7TriRate
import Q7TiltMinor

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice
theorem last13Read0 : (payLast13x00 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 0 := by decide +kernel
theorem last13Read1 : (payLast13x01 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 1 := by decide +kernel
theorem last13Read2 : (payLast13x02 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 2 := by decide +kernel
theorem last13Read3 : (payLast13x03 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 3 := by decide +kernel
theorem last13Read4 : (payLast13x04 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 4 := by decide +kernel
theorem last13Read5 : (payLast13x05 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 5 := by decide +kernel
theorem last13Read6 : (payLast13x06 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 6 := by decide +kernel
theorem last13Read7 : (payLast13x07 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 7 := by decide +kernel
theorem last13Read8 : (payLast13x08 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 8 := by decide +kernel
theorem last13Read9 : (payLast13x09 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 9 := by decide +kernel
theorem last13Read10 : (payLast13x10 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 10 := by decide +kernel
theorem last13Read11 : (payLast13x11 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 11 := by decide +kernel
theorem last13Read12 : (payLast13x12 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 12 := by decide +kernel
theorem last13Read13 : (payLast13x13 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 13 := by decide +kernel
theorem last13Read14 : (payLast13x14 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 14 := by decide +kernel
theorem last13Read15 : (payLast13x15 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 15 := by decide +kernel
theorem last13Read16 : (payLast13x16 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 16 := by decide +kernel
theorem last13Read17 : (payLast13x17 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 17 := by decide +kernel
theorem last13Read18 : (payLast13x18 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 18 := by decide +kernel
theorem last13Read19 : (payLast13x19 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 19 := by decide +kernel
theorem last13Read20 : (payLast13x20 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 20 := by decide +kernel
theorem last13Read21 : (payLast13x21 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 21 := by decide +kernel
theorem last13Read22 : (payLast13x22 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 22 := by decide +kernel
theorem last13Read23 : (payLast13x23 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 23 := by decide +kernel
theorem last13Read24 : (payLast13x24 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 24 := by decide +kernel
theorem last13Read25 : (payLast13x25 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(13:ℤ)))) 25 := by decide +kernel

theorem last13 : End Tilt.tilt (-(13:ℤ)) payLast13 := by
  unfold End payLast13
  refine fuse_head _ _ (by decide +kernel) ?_
  intro i
  fin_cases i
  · exact last13Read0
  · exact last13Read1
  · exact last13Read2
  · exact last13Read3
  · exact last13Read4
  · exact last13Read5
  · exact last13Read6
  · exact last13Read7
  · exact last13Read8
  · exact last13Read9
  · exact last13Read10
  · exact last13Read11
  · exact last13Read12
  · exact last13Read13
  · exact last13Read14
  · exact last13Read15
  · exact last13Read16
  · exact last13Read17
  · exact last13Read18
  · exact last13Read19
  · exact last13Read20
  · exact last13Read21
  · exact last13Read22
  · exact last13Read23
  · exact last13Read24
  · exact last13Read25

end EdenQuad.Tri
#print axioms EdenQuad.Tri.last13
