import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0922at0 : checked cache 9 2 2 0 16 = true := by decide +kernel
theorem line0922at16 : checked cache 9 2 2 16 16 = true := by decide +kernel
theorem line0922at32 : checked cache 9 2 2 32 16 = true := by decide +kernel
theorem line0922at48 : checked cache 9 2 2 48 16 = true := by decide +kernel
theorem line0922at64 : checked cache 9 2 2 64 16 = true := by decide +kernel
theorem line0922at80 : checked cache 9 2 2 80 16 = true := by decide +kernel
theorem line0922at96 : checked cache 9 2 2 96 16 = true := by decide +kernel
theorem line0922at112 : checked cache 9 2 2 112 16 = true := by decide +kernel
theorem line0922at128 : checked cache 9 2 2 128 16 = true := by decide +kernel
theorem line0922at144 : checked cache 9 2 2 144 16 = true := by decide +kernel
theorem line0922at160 : checked cache 9 2 2 160 16 = true := by decide +kernel
theorem line0922at176 : checked cache 9 2 2 176 16 = true := by decide +kernel
theorem line0922at192 : checked cache 9 2 2 192 16 = true := by decide +kernel
theorem line0922at208 : checked cache 9 2 2 208 16 = true := by decide +kernel
theorem line0922at224 : checked cache 9 2 2 224 16 = true := by decide +kernel
theorem line0922at240 : checked cache 9 2 2 240 16 = true := by decide +kernel
theorem line0922at256 : checked cache 9 2 2 256 16 = true := by decide +kernel
theorem line0922at272 : checked cache 9 2 2 272 16 = true := by decide +kernel
theorem line0922at288 : checked cache 9 2 2 288 16 = true := by decide +kernel
theorem line0922at304 : checked cache 9 2 2 304 8 = true := by decide +kernel

theorem safe0922 : Passed 9 2 2 :=
  pass_check (k:=312) (combine_check (x:=160) (y:=152) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0922at0 line0922at16) (combine_check (x:=16) (y:=32) line0922at32 (combine_check (x:=16) (y:=16) line0922at48 line0922at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0922at80 line0922at96) (combine_check (x:=16) (y:=32) line0922at112 (combine_check (x:=16) (y:=16) line0922at128 line0922at144)))) (combine_check (x:=80) (y:=72) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0922at160 line0922at176) (combine_check (x:=16) (y:=32) line0922at192 (combine_check (x:=16) (y:=16) line0922at208 line0922at224))) (combine_check (x:=32) (y:=40) (combine_check (x:=16) (y:=16) line0922at240 line0922at256) (combine_check (x:=16) (y:=24) line0922at272 (combine_check (x:=16) (y:=8) line0922at288 line0922at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0922
