import TriRawRecenter
import S6Raw0000

namespace EdenTri.Raw
open EdenSix
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 350000
theorem verify0000at0 : fitRange 0 0 0 c0000 0 16 = true := by decide +kernel
theorem verify0000at16 : fitRange 0 0 0 c0000 16 16 = true := by decide +kernel
theorem verify0000at32 : fitRange 0 0 0 c0000 32 16 = true := by decide +kernel
theorem verify0000at48 : fitRange 0 0 0 c0000 48 16 = true := by decide +kernel
theorem verify0000at64 : fitRange 0 0 0 c0000 64 16 = true := by decide +kernel
theorem verify0000at80 : fitRange 0 0 0 c0000 80 16 = true := by decide +kernel
theorem verify0000at96 : fitRange 0 0 0 c0000 96 16 = true := by decide +kernel
theorem verify0000at112 : fitRange 0 0 0 c0000 112 16 = true := by decide +kernel
theorem verify0000at128 : fitRange 0 0 0 c0000 128 16 = true := by decide +kernel
theorem verify0000at144 : fitRange 0 0 0 c0000 144 16 = true := by decide +kernel
theorem verify0000at160 : fitRange 0 0 0 c0000 160 16 = true := by decide +kernel
theorem verify0000at176 : fitRange 0 0 0 c0000 176 16 = true := by decide +kernel
theorem verify0000at192 : fitRange 0 0 0 c0000 192 16 = true := by decide +kernel
theorem verify0000at208 : fitRange 0 0 0 c0000 208 16 = true := by decide +kernel
theorem verify0000at224 : fitRange 0 0 0 c0000 224 16 = true := by decide +kernel
theorem verify0000at240 : fitRange 0 0 0 c0000 240 16 = true := by decide +kernel
theorem verify0000at256 : fitRange 0 0 0 c0000 256 16 = true := by decide +kernel
theorem verify0000at272 : fitRange 0 0 0 c0000 272 4 = true := by decide +kernel

theorem whole0000 : fitRange 0 0 0 c0000 0 276 = true :=
  (fit_append (x:=256) (y:=20) (fit_append (x:=128) (y:=128) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0000at0 verify0000at16) (fit_append (x:=16) (y:=16) verify0000at32 verify0000at48)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0000at64 verify0000at80) (fit_append (x:=16) (y:=16) verify0000at96 verify0000at112))) (fit_append (x:=64) (y:=64) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0000at128 verify0000at144) (fit_append (x:=16) (y:=16) verify0000at160 verify0000at176)) (fit_append (x:=32) (y:=32) (fit_append (x:=16) (y:=16) verify0000at192 verify0000at208) (fit_append (x:=16) (y:=16) verify0000at224 verify0000at240)))) (fit_append (x:=16) (y:=4) verify0000at256 verify0000at272))
theorem count0000 : c0000.length = 276 := by decide +kernel

end EdenTri.Raw
#print axioms EdenTri.Raw.whole0000
#print axioms EdenTri.Raw.count0000
