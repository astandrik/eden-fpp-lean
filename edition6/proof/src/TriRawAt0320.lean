import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0320at0 : checked cache 3 2 0 0 16 = true := by decide +kernel
theorem line0320at16 : checked cache 3 2 0 16 16 = true := by decide +kernel
theorem line0320at32 : checked cache 3 2 0 32 16 = true := by decide +kernel
theorem line0320at48 : checked cache 3 2 0 48 16 = true := by decide +kernel
theorem line0320at64 : checked cache 3 2 0 64 16 = true := by decide +kernel
theorem line0320at80 : checked cache 3 2 0 80 16 = true := by decide +kernel
theorem line0320at96 : checked cache 3 2 0 96 16 = true := by decide +kernel
theorem line0320at112 : checked cache 3 2 0 112 16 = true := by decide +kernel
theorem line0320at128 : checked cache 3 2 0 128 16 = true := by decide +kernel
theorem line0320at144 : checked cache 3 2 0 144 16 = true := by decide +kernel
theorem line0320at160 : checked cache 3 2 0 160 16 = true := by decide +kernel
theorem line0320at176 : checked cache 3 2 0 176 16 = true := by decide +kernel
theorem line0320at192 : checked cache 3 2 0 192 16 = true := by decide +kernel
theorem line0320at208 : checked cache 3 2 0 208 16 = true := by decide +kernel
theorem line0320at224 : checked cache 3 2 0 224 16 = true := by decide +kernel
theorem line0320at240 : checked cache 3 2 0 240 16 = true := by decide +kernel
theorem line0320at256 : checked cache 3 2 0 256 16 = true := by decide +kernel
theorem line0320at272 : checked cache 3 2 0 272 16 = true := by decide +kernel

theorem safe0320 : Passed 3 2 0 :=
  pass_check (k:=288) (combine_check (x:=144) (y:=144) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0320at0 line0320at16) (combine_check (x:=16) (y:=16) line0320at32 line0320at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0320at64 line0320at80) (combine_check (x:=16) (y:=32) line0320at96 (combine_check (x:=16) (y:=16) line0320at112 line0320at128)))) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0320at144 line0320at160) (combine_check (x:=16) (y:=16) line0320at176 line0320at192)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0320at208 line0320at224) (combine_check (x:=16) (y:=32) line0320at240 (combine_check (x:=16) (y:=16) line0320at256 line0320at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0320
