import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0312at0 : checked cache 3 1 2 0 16 = true := by decide +kernel
theorem line0312at16 : checked cache 3 1 2 16 16 = true := by decide +kernel
theorem line0312at32 : checked cache 3 1 2 32 16 = true := by decide +kernel
theorem line0312at48 : checked cache 3 1 2 48 16 = true := by decide +kernel
theorem line0312at64 : checked cache 3 1 2 64 16 = true := by decide +kernel
theorem line0312at80 : checked cache 3 1 2 80 16 = true := by decide +kernel
theorem line0312at96 : checked cache 3 1 2 96 16 = true := by decide +kernel
theorem line0312at112 : checked cache 3 1 2 112 16 = true := by decide +kernel
theorem line0312at128 : checked cache 3 1 2 128 16 = true := by decide +kernel
theorem line0312at144 : checked cache 3 1 2 144 16 = true := by decide +kernel
theorem line0312at160 : checked cache 3 1 2 160 16 = true := by decide +kernel
theorem line0312at176 : checked cache 3 1 2 176 16 = true := by decide +kernel
theorem line0312at192 : checked cache 3 1 2 192 16 = true := by decide +kernel
theorem line0312at208 : checked cache 3 1 2 208 16 = true := by decide +kernel
theorem line0312at224 : checked cache 3 1 2 224 16 = true := by decide +kernel
theorem line0312at240 : checked cache 3 1 2 240 16 = true := by decide +kernel
theorem line0312at256 : checked cache 3 1 2 256 16 = true := by decide +kernel
theorem line0312at272 : checked cache 3 1 2 272 16 = true := by decide +kernel

theorem safe0312 : Passed 3 1 2 :=
  pass_check (k:=288) (combine_check (x:=144) (y:=144) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0312at0 line0312at16) (combine_check (x:=16) (y:=16) line0312at32 line0312at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0312at64 line0312at80) (combine_check (x:=16) (y:=32) line0312at96 (combine_check (x:=16) (y:=16) line0312at112 line0312at128)))) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0312at144 line0312at160) (combine_check (x:=16) (y:=16) line0312at176 line0312at192)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0312at208 line0312at224) (combine_check (x:=16) (y:=32) line0312at240 (combine_check (x:=16) (y:=16) line0312at256 line0312at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0312
