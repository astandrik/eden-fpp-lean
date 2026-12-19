import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0102at0 : checked cache 1 0 2 0 16 = true := by decide +kernel
theorem line0102at16 : checked cache 1 0 2 16 16 = true := by decide +kernel
theorem line0102at32 : checked cache 1 0 2 32 16 = true := by decide +kernel
theorem line0102at48 : checked cache 1 0 2 48 16 = true := by decide +kernel
theorem line0102at64 : checked cache 1 0 2 64 16 = true := by decide +kernel
theorem line0102at80 : checked cache 1 0 2 80 16 = true := by decide +kernel
theorem line0102at96 : checked cache 1 0 2 96 16 = true := by decide +kernel
theorem line0102at112 : checked cache 1 0 2 112 16 = true := by decide +kernel
theorem line0102at128 : checked cache 1 0 2 128 16 = true := by decide +kernel
theorem line0102at144 : checked cache 1 0 2 144 16 = true := by decide +kernel
theorem line0102at160 : checked cache 1 0 2 160 16 = true := by decide +kernel
theorem line0102at176 : checked cache 1 0 2 176 16 = true := by decide +kernel
theorem line0102at192 : checked cache 1 0 2 192 16 = true := by decide +kernel
theorem line0102at208 : checked cache 1 0 2 208 16 = true := by decide +kernel
theorem line0102at224 : checked cache 1 0 2 224 16 = true := by decide +kernel
theorem line0102at240 : checked cache 1 0 2 240 16 = true := by decide +kernel
theorem line0102at256 : checked cache 1 0 2 256 16 = true := by decide +kernel
theorem line0102at272 : checked cache 1 0 2 272 8 = true := by decide +kernel

theorem safe0102 : Passed 1 0 2 :=
  pass_check (k:=280) (combine_check (x:=144) (y:=136) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0102at0 line0102at16) (combine_check (x:=16) (y:=16) line0102at32 line0102at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0102at64 line0102at80) (combine_check (x:=16) (y:=32) line0102at96 (combine_check (x:=16) (y:=16) line0102at112 line0102at128)))) (combine_check (x:=64) (y:=72) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0102at144 line0102at160) (combine_check (x:=16) (y:=16) line0102at176 line0102at192)) (combine_check (x:=32) (y:=40) (combine_check (x:=16) (y:=16) line0102at208 line0102at224) (combine_check (x:=16) (y:=24) line0102at240 (combine_check (x:=16) (y:=8) line0102at256 line0102at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0102
