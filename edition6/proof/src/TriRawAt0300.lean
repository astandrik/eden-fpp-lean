import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0300at0 : checked cache 3 0 0 0 16 = true := by decide +kernel
theorem line0300at16 : checked cache 3 0 0 16 16 = true := by decide +kernel
theorem line0300at32 : checked cache 3 0 0 32 16 = true := by decide +kernel
theorem line0300at48 : checked cache 3 0 0 48 16 = true := by decide +kernel
theorem line0300at64 : checked cache 3 0 0 64 16 = true := by decide +kernel
theorem line0300at80 : checked cache 3 0 0 80 16 = true := by decide +kernel
theorem line0300at96 : checked cache 3 0 0 96 16 = true := by decide +kernel
theorem line0300at112 : checked cache 3 0 0 112 16 = true := by decide +kernel
theorem line0300at128 : checked cache 3 0 0 128 16 = true := by decide +kernel
theorem line0300at144 : checked cache 3 0 0 144 16 = true := by decide +kernel
theorem line0300at160 : checked cache 3 0 0 160 16 = true := by decide +kernel
theorem line0300at176 : checked cache 3 0 0 176 16 = true := by decide +kernel
theorem line0300at192 : checked cache 3 0 0 192 16 = true := by decide +kernel
theorem line0300at208 : checked cache 3 0 0 208 16 = true := by decide +kernel
theorem line0300at224 : checked cache 3 0 0 224 16 = true := by decide +kernel
theorem line0300at240 : checked cache 3 0 0 240 16 = true := by decide +kernel
theorem line0300at256 : checked cache 3 0 0 256 16 = true := by decide +kernel
theorem line0300at272 : checked cache 3 0 0 272 16 = true := by decide +kernel

theorem safe0300 : Passed 3 0 0 :=
  pass_check (k:=288) (combine_check (x:=144) (y:=144) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0300at0 line0300at16) (combine_check (x:=16) (y:=16) line0300at32 line0300at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0300at64 line0300at80) (combine_check (x:=16) (y:=32) line0300at96 (combine_check (x:=16) (y:=16) line0300at112 line0300at128)))) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0300at144 line0300at160) (combine_check (x:=16) (y:=16) line0300at176 line0300at192)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0300at208 line0300at224) (combine_check (x:=16) (y:=32) line0300at240 (combine_check (x:=16) (y:=16) line0300at256 line0300at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0300
