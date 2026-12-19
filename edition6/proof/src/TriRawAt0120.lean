import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0120at0 : checked cache 1 2 0 0 16 = true := by decide +kernel
theorem line0120at16 : checked cache 1 2 0 16 16 = true := by decide +kernel
theorem line0120at32 : checked cache 1 2 0 32 16 = true := by decide +kernel
theorem line0120at48 : checked cache 1 2 0 48 16 = true := by decide +kernel
theorem line0120at64 : checked cache 1 2 0 64 16 = true := by decide +kernel
theorem line0120at80 : checked cache 1 2 0 80 16 = true := by decide +kernel
theorem line0120at96 : checked cache 1 2 0 96 16 = true := by decide +kernel
theorem line0120at112 : checked cache 1 2 0 112 16 = true := by decide +kernel
theorem line0120at128 : checked cache 1 2 0 128 16 = true := by decide +kernel
theorem line0120at144 : checked cache 1 2 0 144 16 = true := by decide +kernel
theorem line0120at160 : checked cache 1 2 0 160 16 = true := by decide +kernel
theorem line0120at176 : checked cache 1 2 0 176 16 = true := by decide +kernel
theorem line0120at192 : checked cache 1 2 0 192 16 = true := by decide +kernel
theorem line0120at208 : checked cache 1 2 0 208 16 = true := by decide +kernel
theorem line0120at224 : checked cache 1 2 0 224 16 = true := by decide +kernel
theorem line0120at240 : checked cache 1 2 0 240 16 = true := by decide +kernel
theorem line0120at256 : checked cache 1 2 0 256 16 = true := by decide +kernel
theorem line0120at272 : checked cache 1 2 0 272 8 = true := by decide +kernel

theorem safe0120 : Passed 1 2 0 :=
  pass_check (k:=280) (combine_check (x:=144) (y:=136) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0120at0 line0120at16) (combine_check (x:=16) (y:=16) line0120at32 line0120at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0120at64 line0120at80) (combine_check (x:=16) (y:=32) line0120at96 (combine_check (x:=16) (y:=16) line0120at112 line0120at128)))) (combine_check (x:=64) (y:=72) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0120at144 line0120at160) (combine_check (x:=16) (y:=16) line0120at176 line0120at192)) (combine_check (x:=32) (y:=40) (combine_check (x:=16) (y:=16) line0120at208 line0120at224) (combine_check (x:=16) (y:=24) line0120at240 (combine_check (x:=16) (y:=8) line0120at256 line0120at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0120
