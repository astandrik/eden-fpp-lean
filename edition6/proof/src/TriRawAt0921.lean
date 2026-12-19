import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0921at0 : checked cache 9 2 1 0 16 = true := by decide +kernel
theorem line0921at16 : checked cache 9 2 1 16 16 = true := by decide +kernel
theorem line0921at32 : checked cache 9 2 1 32 16 = true := by decide +kernel
theorem line0921at48 : checked cache 9 2 1 48 16 = true := by decide +kernel
theorem line0921at64 : checked cache 9 2 1 64 16 = true := by decide +kernel
theorem line0921at80 : checked cache 9 2 1 80 16 = true := by decide +kernel
theorem line0921at96 : checked cache 9 2 1 96 16 = true := by decide +kernel
theorem line0921at112 : checked cache 9 2 1 112 16 = true := by decide +kernel
theorem line0921at128 : checked cache 9 2 1 128 16 = true := by decide +kernel
theorem line0921at144 : checked cache 9 2 1 144 16 = true := by decide +kernel
theorem line0921at160 : checked cache 9 2 1 160 16 = true := by decide +kernel
theorem line0921at176 : checked cache 9 2 1 176 16 = true := by decide +kernel
theorem line0921at192 : checked cache 9 2 1 192 16 = true := by decide +kernel
theorem line0921at208 : checked cache 9 2 1 208 16 = true := by decide +kernel
theorem line0921at224 : checked cache 9 2 1 224 16 = true := by decide +kernel
theorem line0921at240 : checked cache 9 2 1 240 16 = true := by decide +kernel
theorem line0921at256 : checked cache 9 2 1 256 16 = true := by decide +kernel
theorem line0921at272 : checked cache 9 2 1 272 16 = true := by decide +kernel
theorem line0921at288 : checked cache 9 2 1 288 16 = true := by decide +kernel
theorem line0921at304 : checked cache 9 2 1 304 8 = true := by decide +kernel

theorem safe0921 : Passed 9 2 1 :=
  pass_check (k:=312) (combine_check (x:=160) (y:=152) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0921at0 line0921at16) (combine_check (x:=16) (y:=32) line0921at32 (combine_check (x:=16) (y:=16) line0921at48 line0921at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0921at80 line0921at96) (combine_check (x:=16) (y:=32) line0921at112 (combine_check (x:=16) (y:=16) line0921at128 line0921at144)))) (combine_check (x:=80) (y:=72) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0921at160 line0921at176) (combine_check (x:=16) (y:=32) line0921at192 (combine_check (x:=16) (y:=16) line0921at208 line0921at224))) (combine_check (x:=32) (y:=40) (combine_check (x:=16) (y:=16) line0921at240 line0921at256) (combine_check (x:=16) (y:=24) line0921at272 (combine_check (x:=16) (y:=8) line0921at288 line0921at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0921
