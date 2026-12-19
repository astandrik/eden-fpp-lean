import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0000at0 : checked cache 0 0 0 0 16 = true := by decide +kernel
theorem line0000at16 : checked cache 0 0 0 16 16 = true := by decide +kernel
theorem line0000at32 : checked cache 0 0 0 32 16 = true := by decide +kernel
theorem line0000at48 : checked cache 0 0 0 48 16 = true := by decide +kernel
theorem line0000at64 : checked cache 0 0 0 64 16 = true := by decide +kernel
theorem line0000at80 : checked cache 0 0 0 80 16 = true := by decide +kernel
theorem line0000at96 : checked cache 0 0 0 96 16 = true := by decide +kernel
theorem line0000at112 : checked cache 0 0 0 112 16 = true := by decide +kernel
theorem line0000at128 : checked cache 0 0 0 128 16 = true := by decide +kernel
theorem line0000at144 : checked cache 0 0 0 144 16 = true := by decide +kernel
theorem line0000at160 : checked cache 0 0 0 160 16 = true := by decide +kernel
theorem line0000at176 : checked cache 0 0 0 176 16 = true := by decide +kernel
theorem line0000at192 : checked cache 0 0 0 192 16 = true := by decide +kernel
theorem line0000at208 : checked cache 0 0 0 208 16 = true := by decide +kernel
theorem line0000at224 : checked cache 0 0 0 224 16 = true := by decide +kernel
theorem line0000at240 : checked cache 0 0 0 240 16 = true := by decide +kernel
theorem line0000at256 : checked cache 0 0 0 256 16 = true := by decide +kernel
theorem line0000at272 : checked cache 0 0 0 272 4 = true := by decide +kernel

theorem safe0000 : Passed 0 0 0 :=
  pass_check (k:=276) (combine_check (x:=144) (y:=132) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0000at0 line0000at16) (combine_check (x:=16) (y:=16) line0000at32 line0000at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0000at64 line0000at80) (combine_check (x:=16) (y:=32) line0000at96 (combine_check (x:=16) (y:=16) line0000at112 line0000at128)))) (combine_check (x:=64) (y:=68) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0000at144 line0000at160) (combine_check (x:=16) (y:=16) line0000at176 line0000at192)) (combine_check (x:=32) (y:=36) (combine_check (x:=16) (y:=16) line0000at208 line0000at224) (combine_check (x:=16) (y:=20) line0000at240 (combine_check (x:=16) (y:=4) line0000at256 line0000at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0000
