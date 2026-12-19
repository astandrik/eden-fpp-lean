import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0522at0 : checked cache 5 2 2 0 16 = true := by decide +kernel
theorem line0522at16 : checked cache 5 2 2 16 16 = true := by decide +kernel
theorem line0522at32 : checked cache 5 2 2 32 16 = true := by decide +kernel
theorem line0522at48 : checked cache 5 2 2 48 16 = true := by decide +kernel
theorem line0522at64 : checked cache 5 2 2 64 16 = true := by decide +kernel
theorem line0522at80 : checked cache 5 2 2 80 16 = true := by decide +kernel
theorem line0522at96 : checked cache 5 2 2 96 16 = true := by decide +kernel
theorem line0522at112 : checked cache 5 2 2 112 16 = true := by decide +kernel
theorem line0522at128 : checked cache 5 2 2 128 16 = true := by decide +kernel
theorem line0522at144 : checked cache 5 2 2 144 16 = true := by decide +kernel
theorem line0522at160 : checked cache 5 2 2 160 16 = true := by decide +kernel
theorem line0522at176 : checked cache 5 2 2 176 16 = true := by decide +kernel
theorem line0522at192 : checked cache 5 2 2 192 16 = true := by decide +kernel
theorem line0522at208 : checked cache 5 2 2 208 16 = true := by decide +kernel
theorem line0522at224 : checked cache 5 2 2 224 16 = true := by decide +kernel
theorem line0522at240 : checked cache 5 2 2 240 16 = true := by decide +kernel
theorem line0522at256 : checked cache 5 2 2 256 16 = true := by decide +kernel
theorem line0522at272 : checked cache 5 2 2 272 16 = true := by decide +kernel
theorem line0522at288 : checked cache 5 2 2 288 8 = true := by decide +kernel

theorem safe0522 : Passed 5 2 2 :=
  pass_check (k:=296) (combine_check (x:=144) (y:=152) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0522at0 line0522at16) (combine_check (x:=16) (y:=16) line0522at32 line0522at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0522at64 line0522at80) (combine_check (x:=16) (y:=32) line0522at96 (combine_check (x:=16) (y:=16) line0522at112 line0522at128)))) (combine_check (x:=80) (y:=72) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0522at144 line0522at160) (combine_check (x:=16) (y:=32) line0522at176 (combine_check (x:=16) (y:=16) line0522at192 line0522at208))) (combine_check (x:=32) (y:=40) (combine_check (x:=16) (y:=16) line0522at224 line0522at240) (combine_check (x:=16) (y:=24) line0522at256 (combine_check (x:=16) (y:=8) line0522at272 line0522at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0522
