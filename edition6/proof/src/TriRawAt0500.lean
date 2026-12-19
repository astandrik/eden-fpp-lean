import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0500at0 : checked cache 5 0 0 0 16 = true := by decide +kernel
theorem line0500at16 : checked cache 5 0 0 16 16 = true := by decide +kernel
theorem line0500at32 : checked cache 5 0 0 32 16 = true := by decide +kernel
theorem line0500at48 : checked cache 5 0 0 48 16 = true := by decide +kernel
theorem line0500at64 : checked cache 5 0 0 64 16 = true := by decide +kernel
theorem line0500at80 : checked cache 5 0 0 80 16 = true := by decide +kernel
theorem line0500at96 : checked cache 5 0 0 96 16 = true := by decide +kernel
theorem line0500at112 : checked cache 5 0 0 112 16 = true := by decide +kernel
theorem line0500at128 : checked cache 5 0 0 128 16 = true := by decide +kernel
theorem line0500at144 : checked cache 5 0 0 144 16 = true := by decide +kernel
theorem line0500at160 : checked cache 5 0 0 160 16 = true := by decide +kernel
theorem line0500at176 : checked cache 5 0 0 176 16 = true := by decide +kernel
theorem line0500at192 : checked cache 5 0 0 192 16 = true := by decide +kernel
theorem line0500at208 : checked cache 5 0 0 208 16 = true := by decide +kernel
theorem line0500at224 : checked cache 5 0 0 224 16 = true := by decide +kernel
theorem line0500at240 : checked cache 5 0 0 240 16 = true := by decide +kernel
theorem line0500at256 : checked cache 5 0 0 256 16 = true := by decide +kernel
theorem line0500at272 : checked cache 5 0 0 272 16 = true := by decide +kernel
theorem line0500at288 : checked cache 5 0 0 288 8 = true := by decide +kernel

theorem safe0500 : Passed 5 0 0 :=
  pass_check (k:=296) (combine_check (x:=144) (y:=152) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0500at0 line0500at16) (combine_check (x:=16) (y:=16) line0500at32 line0500at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0500at64 line0500at80) (combine_check (x:=16) (y:=32) line0500at96 (combine_check (x:=16) (y:=16) line0500at112 line0500at128)))) (combine_check (x:=80) (y:=72) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0500at144 line0500at160) (combine_check (x:=16) (y:=32) line0500at176 (combine_check (x:=16) (y:=16) line0500at192 line0500at208))) (combine_check (x:=32) (y:=40) (combine_check (x:=16) (y:=16) line0500at224 line0500at240) (combine_check (x:=16) (y:=24) line0500at256 (combine_check (x:=16) (y:=8) line0500at272 line0500at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0500
