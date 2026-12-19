import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0501at0 : checked cache 5 0 1 0 16 = true := by decide +kernel
theorem line0501at16 : checked cache 5 0 1 16 16 = true := by decide +kernel
theorem line0501at32 : checked cache 5 0 1 32 16 = true := by decide +kernel
theorem line0501at48 : checked cache 5 0 1 48 16 = true := by decide +kernel
theorem line0501at64 : checked cache 5 0 1 64 16 = true := by decide +kernel
theorem line0501at80 : checked cache 5 0 1 80 16 = true := by decide +kernel
theorem line0501at96 : checked cache 5 0 1 96 16 = true := by decide +kernel
theorem line0501at112 : checked cache 5 0 1 112 16 = true := by decide +kernel
theorem line0501at128 : checked cache 5 0 1 128 16 = true := by decide +kernel
theorem line0501at144 : checked cache 5 0 1 144 16 = true := by decide +kernel
theorem line0501at160 : checked cache 5 0 1 160 16 = true := by decide +kernel
theorem line0501at176 : checked cache 5 0 1 176 16 = true := by decide +kernel
theorem line0501at192 : checked cache 5 0 1 192 16 = true := by decide +kernel
theorem line0501at208 : checked cache 5 0 1 208 16 = true := by decide +kernel
theorem line0501at224 : checked cache 5 0 1 224 16 = true := by decide +kernel
theorem line0501at240 : checked cache 5 0 1 240 16 = true := by decide +kernel
theorem line0501at256 : checked cache 5 0 1 256 16 = true := by decide +kernel
theorem line0501at272 : checked cache 5 0 1 272 16 = true := by decide +kernel
theorem line0501at288 : checked cache 5 0 1 288 8 = true := by decide +kernel

theorem safe0501 : Passed 5 0 1 :=
  pass_check (k:=296) (combine_check (x:=144) (y:=152) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0501at0 line0501at16) (combine_check (x:=16) (y:=16) line0501at32 line0501at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0501at64 line0501at80) (combine_check (x:=16) (y:=32) line0501at96 (combine_check (x:=16) (y:=16) line0501at112 line0501at128)))) (combine_check (x:=80) (y:=72) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0501at144 line0501at160) (combine_check (x:=16) (y:=32) line0501at176 (combine_check (x:=16) (y:=16) line0501at192 line0501at208))) (combine_check (x:=32) (y:=40) (combine_check (x:=16) (y:=16) line0501at224 line0501at240) (combine_check (x:=16) (y:=24) line0501at256 (combine_check (x:=16) (y:=8) line0501at272 line0501at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0501
