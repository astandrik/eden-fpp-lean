import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0512at0 : checked cache 5 1 2 0 16 = true := by decide +kernel
theorem line0512at16 : checked cache 5 1 2 16 16 = true := by decide +kernel
theorem line0512at32 : checked cache 5 1 2 32 16 = true := by decide +kernel
theorem line0512at48 : checked cache 5 1 2 48 16 = true := by decide +kernel
theorem line0512at64 : checked cache 5 1 2 64 16 = true := by decide +kernel
theorem line0512at80 : checked cache 5 1 2 80 16 = true := by decide +kernel
theorem line0512at96 : checked cache 5 1 2 96 16 = true := by decide +kernel
theorem line0512at112 : checked cache 5 1 2 112 16 = true := by decide +kernel
theorem line0512at128 : checked cache 5 1 2 128 16 = true := by decide +kernel
theorem line0512at144 : checked cache 5 1 2 144 16 = true := by decide +kernel
theorem line0512at160 : checked cache 5 1 2 160 16 = true := by decide +kernel
theorem line0512at176 : checked cache 5 1 2 176 16 = true := by decide +kernel
theorem line0512at192 : checked cache 5 1 2 192 16 = true := by decide +kernel
theorem line0512at208 : checked cache 5 1 2 208 16 = true := by decide +kernel
theorem line0512at224 : checked cache 5 1 2 224 16 = true := by decide +kernel
theorem line0512at240 : checked cache 5 1 2 240 16 = true := by decide +kernel
theorem line0512at256 : checked cache 5 1 2 256 16 = true := by decide +kernel
theorem line0512at272 : checked cache 5 1 2 272 16 = true := by decide +kernel
theorem line0512at288 : checked cache 5 1 2 288 8 = true := by decide +kernel

theorem safe0512 : Passed 5 1 2 :=
  pass_check (k:=296) (combine_check (x:=144) (y:=152) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0512at0 line0512at16) (combine_check (x:=16) (y:=16) line0512at32 line0512at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0512at64 line0512at80) (combine_check (x:=16) (y:=32) line0512at96 (combine_check (x:=16) (y:=16) line0512at112 line0512at128)))) (combine_check (x:=80) (y:=72) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0512at144 line0512at160) (combine_check (x:=16) (y:=32) line0512at176 (combine_check (x:=16) (y:=16) line0512at192 line0512at208))) (combine_check (x:=32) (y:=40) (combine_check (x:=16) (y:=16) line0512at224 line0512at240) (combine_check (x:=16) (y:=24) line0512at256 (combine_check (x:=16) (y:=8) line0512at272 line0512at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0512
