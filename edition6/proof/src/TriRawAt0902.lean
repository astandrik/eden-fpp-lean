import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0902at0 : checked cache 9 0 2 0 16 = true := by decide +kernel
theorem line0902at16 : checked cache 9 0 2 16 16 = true := by decide +kernel
theorem line0902at32 : checked cache 9 0 2 32 16 = true := by decide +kernel
theorem line0902at48 : checked cache 9 0 2 48 16 = true := by decide +kernel
theorem line0902at64 : checked cache 9 0 2 64 16 = true := by decide +kernel
theorem line0902at80 : checked cache 9 0 2 80 16 = true := by decide +kernel
theorem line0902at96 : checked cache 9 0 2 96 16 = true := by decide +kernel
theorem line0902at112 : checked cache 9 0 2 112 16 = true := by decide +kernel
theorem line0902at128 : checked cache 9 0 2 128 16 = true := by decide +kernel
theorem line0902at144 : checked cache 9 0 2 144 16 = true := by decide +kernel
theorem line0902at160 : checked cache 9 0 2 160 16 = true := by decide +kernel
theorem line0902at176 : checked cache 9 0 2 176 16 = true := by decide +kernel
theorem line0902at192 : checked cache 9 0 2 192 16 = true := by decide +kernel
theorem line0902at208 : checked cache 9 0 2 208 16 = true := by decide +kernel
theorem line0902at224 : checked cache 9 0 2 224 16 = true := by decide +kernel
theorem line0902at240 : checked cache 9 0 2 240 16 = true := by decide +kernel
theorem line0902at256 : checked cache 9 0 2 256 16 = true := by decide +kernel
theorem line0902at272 : checked cache 9 0 2 272 16 = true := by decide +kernel
theorem line0902at288 : checked cache 9 0 2 288 16 = true := by decide +kernel
theorem line0902at304 : checked cache 9 0 2 304 8 = true := by decide +kernel

theorem safe0902 : Passed 9 0 2 :=
  pass_check (k:=312) (combine_check (x:=160) (y:=152) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0902at0 line0902at16) (combine_check (x:=16) (y:=32) line0902at32 (combine_check (x:=16) (y:=16) line0902at48 line0902at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0902at80 line0902at96) (combine_check (x:=16) (y:=32) line0902at112 (combine_check (x:=16) (y:=16) line0902at128 line0902at144)))) (combine_check (x:=80) (y:=72) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0902at160 line0902at176) (combine_check (x:=16) (y:=32) line0902at192 (combine_check (x:=16) (y:=16) line0902at208 line0902at224))) (combine_check (x:=32) (y:=40) (combine_check (x:=16) (y:=16) line0902at240 line0902at256) (combine_check (x:=16) (y:=24) line0902at272 (combine_check (x:=16) (y:=8) line0902at288 line0902at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0902
