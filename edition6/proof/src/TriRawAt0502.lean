import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0502at0 : checked cache 5 0 2 0 16 = true := by decide +kernel
theorem line0502at16 : checked cache 5 0 2 16 16 = true := by decide +kernel
theorem line0502at32 : checked cache 5 0 2 32 16 = true := by decide +kernel
theorem line0502at48 : checked cache 5 0 2 48 16 = true := by decide +kernel
theorem line0502at64 : checked cache 5 0 2 64 16 = true := by decide +kernel
theorem line0502at80 : checked cache 5 0 2 80 16 = true := by decide +kernel
theorem line0502at96 : checked cache 5 0 2 96 16 = true := by decide +kernel
theorem line0502at112 : checked cache 5 0 2 112 16 = true := by decide +kernel
theorem line0502at128 : checked cache 5 0 2 128 16 = true := by decide +kernel
theorem line0502at144 : checked cache 5 0 2 144 16 = true := by decide +kernel
theorem line0502at160 : checked cache 5 0 2 160 16 = true := by decide +kernel
theorem line0502at176 : checked cache 5 0 2 176 16 = true := by decide +kernel
theorem line0502at192 : checked cache 5 0 2 192 16 = true := by decide +kernel
theorem line0502at208 : checked cache 5 0 2 208 16 = true := by decide +kernel
theorem line0502at224 : checked cache 5 0 2 224 16 = true := by decide +kernel
theorem line0502at240 : checked cache 5 0 2 240 16 = true := by decide +kernel
theorem line0502at256 : checked cache 5 0 2 256 16 = true := by decide +kernel
theorem line0502at272 : checked cache 5 0 2 272 16 = true := by decide +kernel
theorem line0502at288 : checked cache 5 0 2 288 8 = true := by decide +kernel

theorem safe0502 : Passed 5 0 2 :=
  pass_check (k:=296) (combine_check (x:=144) (y:=152) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0502at0 line0502at16) (combine_check (x:=16) (y:=16) line0502at32 line0502at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0502at64 line0502at80) (combine_check (x:=16) (y:=32) line0502at96 (combine_check (x:=16) (y:=16) line0502at112 line0502at128)))) (combine_check (x:=80) (y:=72) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0502at144 line0502at160) (combine_check (x:=16) (y:=32) line0502at176 (combine_check (x:=16) (y:=16) line0502at192 line0502at208))) (combine_check (x:=32) (y:=40) (combine_check (x:=16) (y:=16) line0502at224 line0502at240) (combine_check (x:=16) (y:=24) line0502at256 (combine_check (x:=16) (y:=8) line0502at272 line0502at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0502
