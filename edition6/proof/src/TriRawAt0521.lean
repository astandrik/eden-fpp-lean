import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0521at0 : checked cache 5 2 1 0 16 = true := by decide +kernel
theorem line0521at16 : checked cache 5 2 1 16 16 = true := by decide +kernel
theorem line0521at32 : checked cache 5 2 1 32 16 = true := by decide +kernel
theorem line0521at48 : checked cache 5 2 1 48 16 = true := by decide +kernel
theorem line0521at64 : checked cache 5 2 1 64 16 = true := by decide +kernel
theorem line0521at80 : checked cache 5 2 1 80 16 = true := by decide +kernel
theorem line0521at96 : checked cache 5 2 1 96 16 = true := by decide +kernel
theorem line0521at112 : checked cache 5 2 1 112 16 = true := by decide +kernel
theorem line0521at128 : checked cache 5 2 1 128 16 = true := by decide +kernel
theorem line0521at144 : checked cache 5 2 1 144 16 = true := by decide +kernel
theorem line0521at160 : checked cache 5 2 1 160 16 = true := by decide +kernel
theorem line0521at176 : checked cache 5 2 1 176 16 = true := by decide +kernel
theorem line0521at192 : checked cache 5 2 1 192 16 = true := by decide +kernel
theorem line0521at208 : checked cache 5 2 1 208 16 = true := by decide +kernel
theorem line0521at224 : checked cache 5 2 1 224 16 = true := by decide +kernel
theorem line0521at240 : checked cache 5 2 1 240 16 = true := by decide +kernel
theorem line0521at256 : checked cache 5 2 1 256 16 = true := by decide +kernel
theorem line0521at272 : checked cache 5 2 1 272 16 = true := by decide +kernel
theorem line0521at288 : checked cache 5 2 1 288 8 = true := by decide +kernel

theorem safe0521 : Passed 5 2 1 :=
  pass_check (k:=296) (combine_check (x:=144) (y:=152) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0521at0 line0521at16) (combine_check (x:=16) (y:=16) line0521at32 line0521at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0521at64 line0521at80) (combine_check (x:=16) (y:=32) line0521at96 (combine_check (x:=16) (y:=16) line0521at112 line0521at128)))) (combine_check (x:=80) (y:=72) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0521at144 line0521at160) (combine_check (x:=16) (y:=32) line0521at176 (combine_check (x:=16) (y:=16) line0521at192 line0521at208))) (combine_check (x:=32) (y:=40) (combine_check (x:=16) (y:=16) line0521at224 line0521at240) (combine_check (x:=16) (y:=24) line0521at256 (combine_check (x:=16) (y:=8) line0521at272 line0521at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0521
