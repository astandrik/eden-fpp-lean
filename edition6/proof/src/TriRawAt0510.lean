import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0510at0 : checked cache 5 1 0 0 16 = true := by decide +kernel
theorem line0510at16 : checked cache 5 1 0 16 16 = true := by decide +kernel
theorem line0510at32 : checked cache 5 1 0 32 16 = true := by decide +kernel
theorem line0510at48 : checked cache 5 1 0 48 16 = true := by decide +kernel
theorem line0510at64 : checked cache 5 1 0 64 16 = true := by decide +kernel
theorem line0510at80 : checked cache 5 1 0 80 16 = true := by decide +kernel
theorem line0510at96 : checked cache 5 1 0 96 16 = true := by decide +kernel
theorem line0510at112 : checked cache 5 1 0 112 16 = true := by decide +kernel
theorem line0510at128 : checked cache 5 1 0 128 16 = true := by decide +kernel
theorem line0510at144 : checked cache 5 1 0 144 16 = true := by decide +kernel
theorem line0510at160 : checked cache 5 1 0 160 16 = true := by decide +kernel
theorem line0510at176 : checked cache 5 1 0 176 16 = true := by decide +kernel
theorem line0510at192 : checked cache 5 1 0 192 16 = true := by decide +kernel
theorem line0510at208 : checked cache 5 1 0 208 16 = true := by decide +kernel
theorem line0510at224 : checked cache 5 1 0 224 16 = true := by decide +kernel
theorem line0510at240 : checked cache 5 1 0 240 16 = true := by decide +kernel
theorem line0510at256 : checked cache 5 1 0 256 16 = true := by decide +kernel
theorem line0510at272 : checked cache 5 1 0 272 16 = true := by decide +kernel
theorem line0510at288 : checked cache 5 1 0 288 8 = true := by decide +kernel

theorem safe0510 : Passed 5 1 0 :=
  pass_check (k:=296) (combine_check (x:=144) (y:=152) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0510at0 line0510at16) (combine_check (x:=16) (y:=16) line0510at32 line0510at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0510at64 line0510at80) (combine_check (x:=16) (y:=32) line0510at96 (combine_check (x:=16) (y:=16) line0510at112 line0510at128)))) (combine_check (x:=80) (y:=72) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0510at144 line0510at160) (combine_check (x:=16) (y:=32) line0510at176 (combine_check (x:=16) (y:=16) line0510at192 line0510at208))) (combine_check (x:=32) (y:=40) (combine_check (x:=16) (y:=16) line0510at224 line0510at240) (combine_check (x:=16) (y:=24) line0510at256 (combine_check (x:=16) (y:=8) line0510at272 line0510at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0510
