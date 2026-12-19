import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0710at0 : checked cache 7 1 0 0 16 = true := by decide +kernel
theorem line0710at16 : checked cache 7 1 0 16 16 = true := by decide +kernel
theorem line0710at32 : checked cache 7 1 0 32 16 = true := by decide +kernel
theorem line0710at48 : checked cache 7 1 0 48 16 = true := by decide +kernel
theorem line0710at64 : checked cache 7 1 0 64 16 = true := by decide +kernel
theorem line0710at80 : checked cache 7 1 0 80 16 = true := by decide +kernel
theorem line0710at96 : checked cache 7 1 0 96 16 = true := by decide +kernel
theorem line0710at112 : checked cache 7 1 0 112 16 = true := by decide +kernel
theorem line0710at128 : checked cache 7 1 0 128 16 = true := by decide +kernel
theorem line0710at144 : checked cache 7 1 0 144 16 = true := by decide +kernel
theorem line0710at160 : checked cache 7 1 0 160 16 = true := by decide +kernel
theorem line0710at176 : checked cache 7 1 0 176 16 = true := by decide +kernel
theorem line0710at192 : checked cache 7 1 0 192 16 = true := by decide +kernel
theorem line0710at208 : checked cache 7 1 0 208 16 = true := by decide +kernel
theorem line0710at224 : checked cache 7 1 0 224 16 = true := by decide +kernel
theorem line0710at240 : checked cache 7 1 0 240 16 = true := by decide +kernel
theorem line0710at256 : checked cache 7 1 0 256 16 = true := by decide +kernel
theorem line0710at272 : checked cache 7 1 0 272 16 = true := by decide +kernel
theorem line0710at288 : checked cache 7 1 0 288 16 = true := by decide +kernel

theorem safe0710 : Passed 7 1 0 :=
  pass_check (k:=304) (combine_check (x:=144) (y:=160) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0710at0 line0710at16) (combine_check (x:=16) (y:=16) line0710at32 line0710at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0710at64 line0710at80) (combine_check (x:=16) (y:=32) line0710at96 (combine_check (x:=16) (y:=16) line0710at112 line0710at128)))) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0710at144 line0710at160) (combine_check (x:=16) (y:=32) line0710at176 (combine_check (x:=16) (y:=16) line0710at192 line0710at208))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0710at224 line0710at240) (combine_check (x:=16) (y:=32) line0710at256 (combine_check (x:=16) (y:=16) line0710at272 line0710at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0710
