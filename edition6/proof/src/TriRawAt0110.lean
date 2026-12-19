import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0110at0 : checked cache 1 1 0 0 16 = true := by decide +kernel
theorem line0110at16 : checked cache 1 1 0 16 16 = true := by decide +kernel
theorem line0110at32 : checked cache 1 1 0 32 16 = true := by decide +kernel
theorem line0110at48 : checked cache 1 1 0 48 16 = true := by decide +kernel
theorem line0110at64 : checked cache 1 1 0 64 16 = true := by decide +kernel
theorem line0110at80 : checked cache 1 1 0 80 16 = true := by decide +kernel
theorem line0110at96 : checked cache 1 1 0 96 16 = true := by decide +kernel
theorem line0110at112 : checked cache 1 1 0 112 16 = true := by decide +kernel
theorem line0110at128 : checked cache 1 1 0 128 16 = true := by decide +kernel
theorem line0110at144 : checked cache 1 1 0 144 16 = true := by decide +kernel
theorem line0110at160 : checked cache 1 1 0 160 16 = true := by decide +kernel
theorem line0110at176 : checked cache 1 1 0 176 16 = true := by decide +kernel
theorem line0110at192 : checked cache 1 1 0 192 16 = true := by decide +kernel
theorem line0110at208 : checked cache 1 1 0 208 16 = true := by decide +kernel
theorem line0110at224 : checked cache 1 1 0 224 16 = true := by decide +kernel
theorem line0110at240 : checked cache 1 1 0 240 16 = true := by decide +kernel
theorem line0110at256 : checked cache 1 1 0 256 16 = true := by decide +kernel
theorem line0110at272 : checked cache 1 1 0 272 8 = true := by decide +kernel

theorem safe0110 : Passed 1 1 0 :=
  pass_check (k:=280) (combine_check (x:=144) (y:=136) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0110at0 line0110at16) (combine_check (x:=16) (y:=16) line0110at32 line0110at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0110at64 line0110at80) (combine_check (x:=16) (y:=32) line0110at96 (combine_check (x:=16) (y:=16) line0110at112 line0110at128)))) (combine_check (x:=64) (y:=72) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0110at144 line0110at160) (combine_check (x:=16) (y:=16) line0110at176 line0110at192)) (combine_check (x:=32) (y:=40) (combine_check (x:=16) (y:=16) line0110at208 line0110at224) (combine_check (x:=16) (y:=24) line0110at240 (combine_check (x:=16) (y:=8) line0110at256 line0110at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0110
