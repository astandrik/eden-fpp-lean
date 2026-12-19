import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0511at0 : checked cache 5 1 1 0 16 = true := by decide +kernel
theorem line0511at16 : checked cache 5 1 1 16 16 = true := by decide +kernel
theorem line0511at32 : checked cache 5 1 1 32 16 = true := by decide +kernel
theorem line0511at48 : checked cache 5 1 1 48 16 = true := by decide +kernel
theorem line0511at64 : checked cache 5 1 1 64 16 = true := by decide +kernel
theorem line0511at80 : checked cache 5 1 1 80 16 = true := by decide +kernel
theorem line0511at96 : checked cache 5 1 1 96 16 = true := by decide +kernel
theorem line0511at112 : checked cache 5 1 1 112 16 = true := by decide +kernel
theorem line0511at128 : checked cache 5 1 1 128 16 = true := by decide +kernel
theorem line0511at144 : checked cache 5 1 1 144 16 = true := by decide +kernel
theorem line0511at160 : checked cache 5 1 1 160 16 = true := by decide +kernel
theorem line0511at176 : checked cache 5 1 1 176 16 = true := by decide +kernel
theorem line0511at192 : checked cache 5 1 1 192 16 = true := by decide +kernel
theorem line0511at208 : checked cache 5 1 1 208 16 = true := by decide +kernel
theorem line0511at224 : checked cache 5 1 1 224 16 = true := by decide +kernel
theorem line0511at240 : checked cache 5 1 1 240 16 = true := by decide +kernel
theorem line0511at256 : checked cache 5 1 1 256 16 = true := by decide +kernel
theorem line0511at272 : checked cache 5 1 1 272 16 = true := by decide +kernel
theorem line0511at288 : checked cache 5 1 1 288 8 = true := by decide +kernel

theorem safe0511 : Passed 5 1 1 :=
  pass_check (k:=296) (combine_check (x:=144) (y:=152) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0511at0 line0511at16) (combine_check (x:=16) (y:=16) line0511at32 line0511at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0511at64 line0511at80) (combine_check (x:=16) (y:=32) line0511at96 (combine_check (x:=16) (y:=16) line0511at112 line0511at128)))) (combine_check (x:=80) (y:=72) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0511at144 line0511at160) (combine_check (x:=16) (y:=32) line0511at176 (combine_check (x:=16) (y:=16) line0511at192 line0511at208))) (combine_check (x:=32) (y:=40) (combine_check (x:=16) (y:=16) line0511at224 line0511at240) (combine_check (x:=16) (y:=24) line0511at256 (combine_check (x:=16) (y:=8) line0511at272 line0511at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0511
