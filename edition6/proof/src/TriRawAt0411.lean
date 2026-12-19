import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0411at0 : checked cache 4 1 1 0 16 = true := by decide +kernel
theorem line0411at16 : checked cache 4 1 1 16 16 = true := by decide +kernel
theorem line0411at32 : checked cache 4 1 1 32 16 = true := by decide +kernel
theorem line0411at48 : checked cache 4 1 1 48 16 = true := by decide +kernel
theorem line0411at64 : checked cache 4 1 1 64 16 = true := by decide +kernel
theorem line0411at80 : checked cache 4 1 1 80 16 = true := by decide +kernel
theorem line0411at96 : checked cache 4 1 1 96 16 = true := by decide +kernel
theorem line0411at112 : checked cache 4 1 1 112 16 = true := by decide +kernel
theorem line0411at128 : checked cache 4 1 1 128 16 = true := by decide +kernel
theorem line0411at144 : checked cache 4 1 1 144 16 = true := by decide +kernel
theorem line0411at160 : checked cache 4 1 1 160 16 = true := by decide +kernel
theorem line0411at176 : checked cache 4 1 1 176 16 = true := by decide +kernel
theorem line0411at192 : checked cache 4 1 1 192 16 = true := by decide +kernel
theorem line0411at208 : checked cache 4 1 1 208 16 = true := by decide +kernel
theorem line0411at224 : checked cache 4 1 1 224 16 = true := by decide +kernel
theorem line0411at240 : checked cache 4 1 1 240 16 = true := by decide +kernel
theorem line0411at256 : checked cache 4 1 1 256 16 = true := by decide +kernel
theorem line0411at272 : checked cache 4 1 1 272 16 = true := by decide +kernel
theorem line0411at288 : checked cache 4 1 1 288 4 = true := by decide +kernel

theorem safe0411 : Passed 4 1 1 :=
  pass_check (k:=292) (combine_check (x:=144) (y:=148) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0411at0 line0411at16) (combine_check (x:=16) (y:=16) line0411at32 line0411at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0411at64 line0411at80) (combine_check (x:=16) (y:=32) line0411at96 (combine_check (x:=16) (y:=16) line0411at112 line0411at128)))) (combine_check (x:=80) (y:=68) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0411at144 line0411at160) (combine_check (x:=16) (y:=32) line0411at176 (combine_check (x:=16) (y:=16) line0411at192 line0411at208))) (combine_check (x:=32) (y:=36) (combine_check (x:=16) (y:=16) line0411at224 line0411at240) (combine_check (x:=16) (y:=20) line0411at256 (combine_check (x:=16) (y:=4) line0411at272 line0411at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0411
