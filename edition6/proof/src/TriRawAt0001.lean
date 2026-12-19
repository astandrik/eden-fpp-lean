import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0001at0 : checked cache 0 0 1 0 16 = true := by decide +kernel
theorem line0001at16 : checked cache 0 0 1 16 16 = true := by decide +kernel
theorem line0001at32 : checked cache 0 0 1 32 16 = true := by decide +kernel
theorem line0001at48 : checked cache 0 0 1 48 16 = true := by decide +kernel
theorem line0001at64 : checked cache 0 0 1 64 16 = true := by decide +kernel
theorem line0001at80 : checked cache 0 0 1 80 16 = true := by decide +kernel
theorem line0001at96 : checked cache 0 0 1 96 16 = true := by decide +kernel
theorem line0001at112 : checked cache 0 0 1 112 16 = true := by decide +kernel
theorem line0001at128 : checked cache 0 0 1 128 16 = true := by decide +kernel
theorem line0001at144 : checked cache 0 0 1 144 16 = true := by decide +kernel
theorem line0001at160 : checked cache 0 0 1 160 16 = true := by decide +kernel
theorem line0001at176 : checked cache 0 0 1 176 16 = true := by decide +kernel
theorem line0001at192 : checked cache 0 0 1 192 16 = true := by decide +kernel
theorem line0001at208 : checked cache 0 0 1 208 16 = true := by decide +kernel
theorem line0001at224 : checked cache 0 0 1 224 16 = true := by decide +kernel
theorem line0001at240 : checked cache 0 0 1 240 16 = true := by decide +kernel
theorem line0001at256 : checked cache 0 0 1 256 16 = true := by decide +kernel
theorem line0001at272 : checked cache 0 0 1 272 4 = true := by decide +kernel

theorem safe0001 : Passed 0 0 1 :=
  pass_check (k:=276) (combine_check (x:=144) (y:=132) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0001at0 line0001at16) (combine_check (x:=16) (y:=16) line0001at32 line0001at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0001at64 line0001at80) (combine_check (x:=16) (y:=32) line0001at96 (combine_check (x:=16) (y:=16) line0001at112 line0001at128)))) (combine_check (x:=64) (y:=68) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0001at144 line0001at160) (combine_check (x:=16) (y:=16) line0001at176 line0001at192)) (combine_check (x:=32) (y:=36) (combine_check (x:=16) (y:=16) line0001at208 line0001at224) (combine_check (x:=16) (y:=20) line0001at240 (combine_check (x:=16) (y:=4) line0001at256 line0001at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0001
