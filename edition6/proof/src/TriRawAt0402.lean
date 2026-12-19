import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0402at0 : checked cache 4 0 2 0 16 = true := by decide +kernel
theorem line0402at16 : checked cache 4 0 2 16 16 = true := by decide +kernel
theorem line0402at32 : checked cache 4 0 2 32 16 = true := by decide +kernel
theorem line0402at48 : checked cache 4 0 2 48 16 = true := by decide +kernel
theorem line0402at64 : checked cache 4 0 2 64 16 = true := by decide +kernel
theorem line0402at80 : checked cache 4 0 2 80 16 = true := by decide +kernel
theorem line0402at96 : checked cache 4 0 2 96 16 = true := by decide +kernel
theorem line0402at112 : checked cache 4 0 2 112 16 = true := by decide +kernel
theorem line0402at128 : checked cache 4 0 2 128 16 = true := by decide +kernel
theorem line0402at144 : checked cache 4 0 2 144 16 = true := by decide +kernel
theorem line0402at160 : checked cache 4 0 2 160 16 = true := by decide +kernel
theorem line0402at176 : checked cache 4 0 2 176 16 = true := by decide +kernel
theorem line0402at192 : checked cache 4 0 2 192 16 = true := by decide +kernel
theorem line0402at208 : checked cache 4 0 2 208 16 = true := by decide +kernel
theorem line0402at224 : checked cache 4 0 2 224 16 = true := by decide +kernel
theorem line0402at240 : checked cache 4 0 2 240 16 = true := by decide +kernel
theorem line0402at256 : checked cache 4 0 2 256 16 = true := by decide +kernel
theorem line0402at272 : checked cache 4 0 2 272 16 = true := by decide +kernel
theorem line0402at288 : checked cache 4 0 2 288 4 = true := by decide +kernel

theorem safe0402 : Passed 4 0 2 :=
  pass_check (k:=292) (combine_check (x:=144) (y:=148) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0402at0 line0402at16) (combine_check (x:=16) (y:=16) line0402at32 line0402at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0402at64 line0402at80) (combine_check (x:=16) (y:=32) line0402at96 (combine_check (x:=16) (y:=16) line0402at112 line0402at128)))) (combine_check (x:=80) (y:=68) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0402at144 line0402at160) (combine_check (x:=16) (y:=32) line0402at176 (combine_check (x:=16) (y:=16) line0402at192 line0402at208))) (combine_check (x:=32) (y:=36) (combine_check (x:=16) (y:=16) line0402at224 line0402at240) (combine_check (x:=16) (y:=20) line0402at256 (combine_check (x:=16) (y:=4) line0402at272 line0402at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0402
