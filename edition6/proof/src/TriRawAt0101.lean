import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0101at0 : checked cache 1 0 1 0 16 = true := by decide +kernel
theorem line0101at16 : checked cache 1 0 1 16 16 = true := by decide +kernel
theorem line0101at32 : checked cache 1 0 1 32 16 = true := by decide +kernel
theorem line0101at48 : checked cache 1 0 1 48 16 = true := by decide +kernel
theorem line0101at64 : checked cache 1 0 1 64 16 = true := by decide +kernel
theorem line0101at80 : checked cache 1 0 1 80 16 = true := by decide +kernel
theorem line0101at96 : checked cache 1 0 1 96 16 = true := by decide +kernel
theorem line0101at112 : checked cache 1 0 1 112 16 = true := by decide +kernel
theorem line0101at128 : checked cache 1 0 1 128 16 = true := by decide +kernel
theorem line0101at144 : checked cache 1 0 1 144 16 = true := by decide +kernel
theorem line0101at160 : checked cache 1 0 1 160 16 = true := by decide +kernel
theorem line0101at176 : checked cache 1 0 1 176 16 = true := by decide +kernel
theorem line0101at192 : checked cache 1 0 1 192 16 = true := by decide +kernel
theorem line0101at208 : checked cache 1 0 1 208 16 = true := by decide +kernel
theorem line0101at224 : checked cache 1 0 1 224 16 = true := by decide +kernel
theorem line0101at240 : checked cache 1 0 1 240 16 = true := by decide +kernel
theorem line0101at256 : checked cache 1 0 1 256 16 = true := by decide +kernel
theorem line0101at272 : checked cache 1 0 1 272 8 = true := by decide +kernel

theorem safe0101 : Passed 1 0 1 :=
  pass_check (k:=280) (combine_check (x:=144) (y:=136) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0101at0 line0101at16) (combine_check (x:=16) (y:=16) line0101at32 line0101at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0101at64 line0101at80) (combine_check (x:=16) (y:=32) line0101at96 (combine_check (x:=16) (y:=16) line0101at112 line0101at128)))) (combine_check (x:=64) (y:=72) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0101at144 line0101at160) (combine_check (x:=16) (y:=16) line0101at176 line0101at192)) (combine_check (x:=32) (y:=40) (combine_check (x:=16) (y:=16) line0101at208 line0101at224) (combine_check (x:=16) (y:=24) line0101at240 (combine_check (x:=16) (y:=8) line0101at256 line0101at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0101
