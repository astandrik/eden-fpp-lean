import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0321at0 : checked cache 3 2 1 0 16 = true := by decide +kernel
theorem line0321at16 : checked cache 3 2 1 16 16 = true := by decide +kernel
theorem line0321at32 : checked cache 3 2 1 32 16 = true := by decide +kernel
theorem line0321at48 : checked cache 3 2 1 48 16 = true := by decide +kernel
theorem line0321at64 : checked cache 3 2 1 64 16 = true := by decide +kernel
theorem line0321at80 : checked cache 3 2 1 80 16 = true := by decide +kernel
theorem line0321at96 : checked cache 3 2 1 96 16 = true := by decide +kernel
theorem line0321at112 : checked cache 3 2 1 112 16 = true := by decide +kernel
theorem line0321at128 : checked cache 3 2 1 128 16 = true := by decide +kernel
theorem line0321at144 : checked cache 3 2 1 144 16 = true := by decide +kernel
theorem line0321at160 : checked cache 3 2 1 160 16 = true := by decide +kernel
theorem line0321at176 : checked cache 3 2 1 176 16 = true := by decide +kernel
theorem line0321at192 : checked cache 3 2 1 192 16 = true := by decide +kernel
theorem line0321at208 : checked cache 3 2 1 208 16 = true := by decide +kernel
theorem line0321at224 : checked cache 3 2 1 224 16 = true := by decide +kernel
theorem line0321at240 : checked cache 3 2 1 240 16 = true := by decide +kernel
theorem line0321at256 : checked cache 3 2 1 256 16 = true := by decide +kernel
theorem line0321at272 : checked cache 3 2 1 272 16 = true := by decide +kernel

theorem safe0321 : Passed 3 2 1 :=
  pass_check (k:=288) (combine_check (x:=144) (y:=144) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0321at0 line0321at16) (combine_check (x:=16) (y:=16) line0321at32 line0321at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0321at64 line0321at80) (combine_check (x:=16) (y:=32) line0321at96 (combine_check (x:=16) (y:=16) line0321at112 line0321at128)))) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0321at144 line0321at160) (combine_check (x:=16) (y:=16) line0321at176 line0321at192)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0321at208 line0321at224) (combine_check (x:=16) (y:=32) line0321at240 (combine_check (x:=16) (y:=16) line0321at256 line0321at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0321
