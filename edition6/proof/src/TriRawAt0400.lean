import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0400at0 : checked cache 4 0 0 0 16 = true := by decide +kernel
theorem line0400at16 : checked cache 4 0 0 16 16 = true := by decide +kernel
theorem line0400at32 : checked cache 4 0 0 32 16 = true := by decide +kernel
theorem line0400at48 : checked cache 4 0 0 48 16 = true := by decide +kernel
theorem line0400at64 : checked cache 4 0 0 64 16 = true := by decide +kernel
theorem line0400at80 : checked cache 4 0 0 80 16 = true := by decide +kernel
theorem line0400at96 : checked cache 4 0 0 96 16 = true := by decide +kernel
theorem line0400at112 : checked cache 4 0 0 112 16 = true := by decide +kernel
theorem line0400at128 : checked cache 4 0 0 128 16 = true := by decide +kernel
theorem line0400at144 : checked cache 4 0 0 144 16 = true := by decide +kernel
theorem line0400at160 : checked cache 4 0 0 160 16 = true := by decide +kernel
theorem line0400at176 : checked cache 4 0 0 176 16 = true := by decide +kernel
theorem line0400at192 : checked cache 4 0 0 192 16 = true := by decide +kernel
theorem line0400at208 : checked cache 4 0 0 208 16 = true := by decide +kernel
theorem line0400at224 : checked cache 4 0 0 224 16 = true := by decide +kernel
theorem line0400at240 : checked cache 4 0 0 240 16 = true := by decide +kernel
theorem line0400at256 : checked cache 4 0 0 256 16 = true := by decide +kernel
theorem line0400at272 : checked cache 4 0 0 272 16 = true := by decide +kernel
theorem line0400at288 : checked cache 4 0 0 288 4 = true := by decide +kernel

theorem safe0400 : Passed 4 0 0 :=
  pass_check (k:=292) (combine_check (x:=144) (y:=148) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0400at0 line0400at16) (combine_check (x:=16) (y:=16) line0400at32 line0400at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0400at64 line0400at80) (combine_check (x:=16) (y:=32) line0400at96 (combine_check (x:=16) (y:=16) line0400at112 line0400at128)))) (combine_check (x:=80) (y:=68) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0400at144 line0400at160) (combine_check (x:=16) (y:=32) line0400at176 (combine_check (x:=16) (y:=16) line0400at192 line0400at208))) (combine_check (x:=32) (y:=36) (combine_check (x:=16) (y:=16) line0400at224 line0400at240) (combine_check (x:=16) (y:=20) line0400at256 (combine_check (x:=16) (y:=4) line0400at272 line0400at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0400
