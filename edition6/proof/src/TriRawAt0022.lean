import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0022at0 : checked cache 0 2 2 0 16 = true := by decide +kernel
theorem line0022at16 : checked cache 0 2 2 16 16 = true := by decide +kernel
theorem line0022at32 : checked cache 0 2 2 32 16 = true := by decide +kernel
theorem line0022at48 : checked cache 0 2 2 48 16 = true := by decide +kernel
theorem line0022at64 : checked cache 0 2 2 64 16 = true := by decide +kernel
theorem line0022at80 : checked cache 0 2 2 80 16 = true := by decide +kernel
theorem line0022at96 : checked cache 0 2 2 96 16 = true := by decide +kernel
theorem line0022at112 : checked cache 0 2 2 112 16 = true := by decide +kernel
theorem line0022at128 : checked cache 0 2 2 128 16 = true := by decide +kernel
theorem line0022at144 : checked cache 0 2 2 144 16 = true := by decide +kernel
theorem line0022at160 : checked cache 0 2 2 160 16 = true := by decide +kernel
theorem line0022at176 : checked cache 0 2 2 176 16 = true := by decide +kernel
theorem line0022at192 : checked cache 0 2 2 192 16 = true := by decide +kernel
theorem line0022at208 : checked cache 0 2 2 208 16 = true := by decide +kernel
theorem line0022at224 : checked cache 0 2 2 224 16 = true := by decide +kernel
theorem line0022at240 : checked cache 0 2 2 240 16 = true := by decide +kernel
theorem line0022at256 : checked cache 0 2 2 256 16 = true := by decide +kernel
theorem line0022at272 : checked cache 0 2 2 272 4 = true := by decide +kernel

theorem safe0022 : Passed 0 2 2 :=
  pass_check (k:=276) (combine_check (x:=144) (y:=132) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0022at0 line0022at16) (combine_check (x:=16) (y:=16) line0022at32 line0022at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0022at64 line0022at80) (combine_check (x:=16) (y:=32) line0022at96 (combine_check (x:=16) (y:=16) line0022at112 line0022at128)))) (combine_check (x:=64) (y:=68) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0022at144 line0022at160) (combine_check (x:=16) (y:=16) line0022at176 line0022at192)) (combine_check (x:=32) (y:=36) (combine_check (x:=16) (y:=16) line0022at208 line0022at224) (combine_check (x:=16) (y:=20) line0022at240 (combine_check (x:=16) (y:=4) line0022at256 line0022at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0022
