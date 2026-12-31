import Q7TriHead
import Q7TriRate
import Q7TiltMinor

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice
theorem last02Read0 : (payLast02x00 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 0 := by decide +kernel
theorem last02Read1 : (payLast02x01 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 1 := by decide +kernel
theorem last02Read2 : (payLast02x02 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 2 := by decide +kernel
theorem last02Read3 : (payLast02x03 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 3 := by decide +kernel
theorem last02Read4 : (payLast02x04 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 4 := by decide +kernel
theorem last02Read5 : (payLast02x05 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 5 := by decide +kernel
theorem last02Read6 : (payLast02x06 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 6 := by decide +kernel
theorem last02Read7 : (payLast02x07 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 7 := by decide +kernel
theorem last02Read8 : (payLast02x08 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 8 := by decide +kernel
theorem last02Read9 : (payLast02x09 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 9 := by decide +kernel
theorem last02Read10 : (payLast02x10 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 10 := by decide +kernel
theorem last02Read11 : (payLast02x11 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 11 := by decide +kernel
theorem last02Read12 : (payLast02x12 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 12 := by decide +kernel
theorem last02Read13 : (payLast02x13 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 13 := by decide +kernel
theorem last02Read14 : (payLast02x14 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 14 := by decide +kernel
theorem last02Read15 : (payLast02x15 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 15 := by decide +kernel
theorem last02Read16 : (payLast02x16 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 16 := by decide +kernel
theorem last02Read17 : (payLast02x17 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 17 := by decide +kernel
theorem last02Read18 : (payLast02x18 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 18 := by decide +kernel
theorem last02Read19 : (payLast02x19 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 19 := by decide +kernel
theorem last02Read20 : (payLast02x20 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 20 := by decide +kernel
theorem last02Read21 : (payLast02x21 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 21 := by decide +kernel
theorem last02Read22 : (payLast02x22 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 22 := by decide +kernel
theorem last02Read23 : (payLast02x23 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 23 := by decide +kernel
theorem last02Read24 : (payLast02x24 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 24 := by decide +kernel
theorem last02Read25 : (payLast02x25 : ℤ) = sliceT (fun t z ↦ Tilt.tilt ((pin t z).1 - (-(2:ℤ)))) 25 := by decide +kernel

theorem last02 : End Tilt.tilt (-(2:ℤ)) payLast02 := by
  unfold End payLast02
  refine fuse_head _ _ (by decide +kernel) ?_
  intro i
  fin_cases i
  · exact last02Read0
  · exact last02Read1
  · exact last02Read2
  · exact last02Read3
  · exact last02Read4
  · exact last02Read5
  · exact last02Read6
  · exact last02Read7
  · exact last02Read8
  · exact last02Read9
  · exact last02Read10
  · exact last02Read11
  · exact last02Read12
  · exact last02Read13
  · exact last02Read14
  · exact last02Read15
  · exact last02Read16
  · exact last02Read17
  · exact last02Read18
  · exact last02Read19
  · exact last02Read20
  · exact last02Read21
  · exact last02Read22
  · exact last02Read23
  · exact last02Read24
  · exact last02Read25

end EdenQuad.Tri
#print axioms EdenQuad.Tri.last02
