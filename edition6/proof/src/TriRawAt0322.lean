import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0322at0 : checked cache 3 2 2 0 16 = true := by decide +kernel
theorem line0322at16 : checked cache 3 2 2 16 16 = true := by decide +kernel
theorem line0322at32 : checked cache 3 2 2 32 16 = true := by decide +kernel
theorem line0322at48 : checked cache 3 2 2 48 16 = true := by decide +kernel
theorem line0322at64 : checked cache 3 2 2 64 16 = true := by decide +kernel
theorem line0322at80 : checked cache 3 2 2 80 16 = true := by decide +kernel
theorem line0322at96 : checked cache 3 2 2 96 16 = true := by decide +kernel
theorem line0322at112 : checked cache 3 2 2 112 16 = true := by decide +kernel
theorem line0322at128 : checked cache 3 2 2 128 16 = true := by decide +kernel
theorem line0322at144 : checked cache 3 2 2 144 16 = true := by decide +kernel
theorem line0322at160 : checked cache 3 2 2 160 16 = true := by decide +kernel
theorem line0322at176 : checked cache 3 2 2 176 16 = true := by decide +kernel
theorem line0322at192 : checked cache 3 2 2 192 16 = true := by decide +kernel
theorem line0322at208 : checked cache 3 2 2 208 16 = true := by decide +kernel
theorem line0322at224 : checked cache 3 2 2 224 16 = true := by decide +kernel
theorem line0322at240 : checked cache 3 2 2 240 16 = true := by decide +kernel
theorem line0322at256 : checked cache 3 2 2 256 16 = true := by decide +kernel
theorem line0322at272 : checked cache 3 2 2 272 16 = true := by decide +kernel

theorem safe0322 : Passed 3 2 2 :=
  pass_check (k:=288) (combine_check (x:=144) (y:=144) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0322at0 line0322at16) (combine_check (x:=16) (y:=16) line0322at32 line0322at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0322at64 line0322at80) (combine_check (x:=16) (y:=32) line0322at96 (combine_check (x:=16) (y:=16) line0322at112 line0322at128)))) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0322at144 line0322at160) (combine_check (x:=16) (y:=16) line0322at176 line0322at192)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0322at208 line0322at224) (combine_check (x:=16) (y:=32) line0322at240 (combine_check (x:=16) (y:=16) line0322at256 line0322at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0322
