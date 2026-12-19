import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0422at0 : checked cache 4 2 2 0 16 = true := by decide +kernel
theorem line0422at16 : checked cache 4 2 2 16 16 = true := by decide +kernel
theorem line0422at32 : checked cache 4 2 2 32 16 = true := by decide +kernel
theorem line0422at48 : checked cache 4 2 2 48 16 = true := by decide +kernel
theorem line0422at64 : checked cache 4 2 2 64 16 = true := by decide +kernel
theorem line0422at80 : checked cache 4 2 2 80 16 = true := by decide +kernel
theorem line0422at96 : checked cache 4 2 2 96 16 = true := by decide +kernel
theorem line0422at112 : checked cache 4 2 2 112 16 = true := by decide +kernel
theorem line0422at128 : checked cache 4 2 2 128 16 = true := by decide +kernel
theorem line0422at144 : checked cache 4 2 2 144 16 = true := by decide +kernel
theorem line0422at160 : checked cache 4 2 2 160 16 = true := by decide +kernel
theorem line0422at176 : checked cache 4 2 2 176 16 = true := by decide +kernel
theorem line0422at192 : checked cache 4 2 2 192 16 = true := by decide +kernel
theorem line0422at208 : checked cache 4 2 2 208 16 = true := by decide +kernel
theorem line0422at224 : checked cache 4 2 2 224 16 = true := by decide +kernel
theorem line0422at240 : checked cache 4 2 2 240 16 = true := by decide +kernel
theorem line0422at256 : checked cache 4 2 2 256 16 = true := by decide +kernel
theorem line0422at272 : checked cache 4 2 2 272 16 = true := by decide +kernel
theorem line0422at288 : checked cache 4 2 2 288 4 = true := by decide +kernel

theorem safe0422 : Passed 4 2 2 :=
  pass_check (k:=292) (combine_check (x:=144) (y:=148) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0422at0 line0422at16) (combine_check (x:=16) (y:=16) line0422at32 line0422at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0422at64 line0422at80) (combine_check (x:=16) (y:=32) line0422at96 (combine_check (x:=16) (y:=16) line0422at112 line0422at128)))) (combine_check (x:=80) (y:=68) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0422at144 line0422at160) (combine_check (x:=16) (y:=32) line0422at176 (combine_check (x:=16) (y:=16) line0422at192 line0422at208))) (combine_check (x:=32) (y:=36) (combine_check (x:=16) (y:=16) line0422at224 line0422at240) (combine_check (x:=16) (y:=20) line0422at256 (combine_check (x:=16) (y:=4) line0422at272 line0422at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0422
