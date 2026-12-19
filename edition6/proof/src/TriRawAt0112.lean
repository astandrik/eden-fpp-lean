import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0112at0 : checked cache 1 1 2 0 16 = true := by decide +kernel
theorem line0112at16 : checked cache 1 1 2 16 16 = true := by decide +kernel
theorem line0112at32 : checked cache 1 1 2 32 16 = true := by decide +kernel
theorem line0112at48 : checked cache 1 1 2 48 16 = true := by decide +kernel
theorem line0112at64 : checked cache 1 1 2 64 16 = true := by decide +kernel
theorem line0112at80 : checked cache 1 1 2 80 16 = true := by decide +kernel
theorem line0112at96 : checked cache 1 1 2 96 16 = true := by decide +kernel
theorem line0112at112 : checked cache 1 1 2 112 16 = true := by decide +kernel
theorem line0112at128 : checked cache 1 1 2 128 16 = true := by decide +kernel
theorem line0112at144 : checked cache 1 1 2 144 16 = true := by decide +kernel
theorem line0112at160 : checked cache 1 1 2 160 16 = true := by decide +kernel
theorem line0112at176 : checked cache 1 1 2 176 16 = true := by decide +kernel
theorem line0112at192 : checked cache 1 1 2 192 16 = true := by decide +kernel
theorem line0112at208 : checked cache 1 1 2 208 16 = true := by decide +kernel
theorem line0112at224 : checked cache 1 1 2 224 16 = true := by decide +kernel
theorem line0112at240 : checked cache 1 1 2 240 16 = true := by decide +kernel
theorem line0112at256 : checked cache 1 1 2 256 16 = true := by decide +kernel
theorem line0112at272 : checked cache 1 1 2 272 8 = true := by decide +kernel

theorem safe0112 : Passed 1 1 2 :=
  pass_check (k:=280) (combine_check (x:=144) (y:=136) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0112at0 line0112at16) (combine_check (x:=16) (y:=16) line0112at32 line0112at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0112at64 line0112at80) (combine_check (x:=16) (y:=32) line0112at96 (combine_check (x:=16) (y:=16) line0112at112 line0112at128)))) (combine_check (x:=64) (y:=72) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0112at144 line0112at160) (combine_check (x:=16) (y:=16) line0112at176 line0112at192)) (combine_check (x:=32) (y:=40) (combine_check (x:=16) (y:=16) line0112at208 line0112at224) (combine_check (x:=16) (y:=24) line0112at240 (combine_check (x:=16) (y:=8) line0112at256 line0112at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0112
