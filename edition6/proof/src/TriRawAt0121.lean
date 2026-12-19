import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0121at0 : checked cache 1 2 1 0 16 = true := by decide +kernel
theorem line0121at16 : checked cache 1 2 1 16 16 = true := by decide +kernel
theorem line0121at32 : checked cache 1 2 1 32 16 = true := by decide +kernel
theorem line0121at48 : checked cache 1 2 1 48 16 = true := by decide +kernel
theorem line0121at64 : checked cache 1 2 1 64 16 = true := by decide +kernel
theorem line0121at80 : checked cache 1 2 1 80 16 = true := by decide +kernel
theorem line0121at96 : checked cache 1 2 1 96 16 = true := by decide +kernel
theorem line0121at112 : checked cache 1 2 1 112 16 = true := by decide +kernel
theorem line0121at128 : checked cache 1 2 1 128 16 = true := by decide +kernel
theorem line0121at144 : checked cache 1 2 1 144 16 = true := by decide +kernel
theorem line0121at160 : checked cache 1 2 1 160 16 = true := by decide +kernel
theorem line0121at176 : checked cache 1 2 1 176 16 = true := by decide +kernel
theorem line0121at192 : checked cache 1 2 1 192 16 = true := by decide +kernel
theorem line0121at208 : checked cache 1 2 1 208 16 = true := by decide +kernel
theorem line0121at224 : checked cache 1 2 1 224 16 = true := by decide +kernel
theorem line0121at240 : checked cache 1 2 1 240 16 = true := by decide +kernel
theorem line0121at256 : checked cache 1 2 1 256 16 = true := by decide +kernel
theorem line0121at272 : checked cache 1 2 1 272 8 = true := by decide +kernel

theorem safe0121 : Passed 1 2 1 :=
  pass_check (k:=280) (combine_check (x:=144) (y:=136) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0121at0 line0121at16) (combine_check (x:=16) (y:=16) line0121at32 line0121at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0121at64 line0121at80) (combine_check (x:=16) (y:=32) line0121at96 (combine_check (x:=16) (y:=16) line0121at112 line0121at128)))) (combine_check (x:=64) (y:=72) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0121at144 line0121at160) (combine_check (x:=16) (y:=16) line0121at176 line0121at192)) (combine_check (x:=32) (y:=40) (combine_check (x:=16) (y:=16) line0121at208 line0121at224) (combine_check (x:=16) (y:=24) line0121at240 (combine_check (x:=16) (y:=8) line0121at256 line0121at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0121
