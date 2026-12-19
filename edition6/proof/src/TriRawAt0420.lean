import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0420at0 : checked cache 4 2 0 0 16 = true := by decide +kernel
theorem line0420at16 : checked cache 4 2 0 16 16 = true := by decide +kernel
theorem line0420at32 : checked cache 4 2 0 32 16 = true := by decide +kernel
theorem line0420at48 : checked cache 4 2 0 48 16 = true := by decide +kernel
theorem line0420at64 : checked cache 4 2 0 64 16 = true := by decide +kernel
theorem line0420at80 : checked cache 4 2 0 80 16 = true := by decide +kernel
theorem line0420at96 : checked cache 4 2 0 96 16 = true := by decide +kernel
theorem line0420at112 : checked cache 4 2 0 112 16 = true := by decide +kernel
theorem line0420at128 : checked cache 4 2 0 128 16 = true := by decide +kernel
theorem line0420at144 : checked cache 4 2 0 144 16 = true := by decide +kernel
theorem line0420at160 : checked cache 4 2 0 160 16 = true := by decide +kernel
theorem line0420at176 : checked cache 4 2 0 176 16 = true := by decide +kernel
theorem line0420at192 : checked cache 4 2 0 192 16 = true := by decide +kernel
theorem line0420at208 : checked cache 4 2 0 208 16 = true := by decide +kernel
theorem line0420at224 : checked cache 4 2 0 224 16 = true := by decide +kernel
theorem line0420at240 : checked cache 4 2 0 240 16 = true := by decide +kernel
theorem line0420at256 : checked cache 4 2 0 256 16 = true := by decide +kernel
theorem line0420at272 : checked cache 4 2 0 272 16 = true := by decide +kernel
theorem line0420at288 : checked cache 4 2 0 288 4 = true := by decide +kernel

theorem safe0420 : Passed 4 2 0 :=
  pass_check (k:=292) (combine_check (x:=144) (y:=148) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0420at0 line0420at16) (combine_check (x:=16) (y:=16) line0420at32 line0420at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0420at64 line0420at80) (combine_check (x:=16) (y:=32) line0420at96 (combine_check (x:=16) (y:=16) line0420at112 line0420at128)))) (combine_check (x:=80) (y:=68) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0420at144 line0420at160) (combine_check (x:=16) (y:=32) line0420at176 (combine_check (x:=16) (y:=16) line0420at192 line0420at208))) (combine_check (x:=32) (y:=36) (combine_check (x:=16) (y:=16) line0420at224 line0420at240) (combine_check (x:=16) (y:=20) line0420at256 (combine_check (x:=16) (y:=4) line0420at272 line0420at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0420
