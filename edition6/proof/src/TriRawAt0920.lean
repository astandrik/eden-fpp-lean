import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0920at0 : checked cache 9 2 0 0 16 = true := by decide +kernel
theorem line0920at16 : checked cache 9 2 0 16 16 = true := by decide +kernel
theorem line0920at32 : checked cache 9 2 0 32 16 = true := by decide +kernel
theorem line0920at48 : checked cache 9 2 0 48 16 = true := by decide +kernel
theorem line0920at64 : checked cache 9 2 0 64 16 = true := by decide +kernel
theorem line0920at80 : checked cache 9 2 0 80 16 = true := by decide +kernel
theorem line0920at96 : checked cache 9 2 0 96 16 = true := by decide +kernel
theorem line0920at112 : checked cache 9 2 0 112 16 = true := by decide +kernel
theorem line0920at128 : checked cache 9 2 0 128 16 = true := by decide +kernel
theorem line0920at144 : checked cache 9 2 0 144 16 = true := by decide +kernel
theorem line0920at160 : checked cache 9 2 0 160 16 = true := by decide +kernel
theorem line0920at176 : checked cache 9 2 0 176 16 = true := by decide +kernel
theorem line0920at192 : checked cache 9 2 0 192 16 = true := by decide +kernel
theorem line0920at208 : checked cache 9 2 0 208 16 = true := by decide +kernel
theorem line0920at224 : checked cache 9 2 0 224 16 = true := by decide +kernel
theorem line0920at240 : checked cache 9 2 0 240 16 = true := by decide +kernel
theorem line0920at256 : checked cache 9 2 0 256 16 = true := by decide +kernel
theorem line0920at272 : checked cache 9 2 0 272 16 = true := by decide +kernel
theorem line0920at288 : checked cache 9 2 0 288 16 = true := by decide +kernel
theorem line0920at304 : checked cache 9 2 0 304 8 = true := by decide +kernel

theorem safe0920 : Passed 9 2 0 :=
  pass_check (k:=312) (combine_check (x:=160) (y:=152) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0920at0 line0920at16) (combine_check (x:=16) (y:=32) line0920at32 (combine_check (x:=16) (y:=16) line0920at48 line0920at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0920at80 line0920at96) (combine_check (x:=16) (y:=32) line0920at112 (combine_check (x:=16) (y:=16) line0920at128 line0920at144)))) (combine_check (x:=80) (y:=72) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0920at160 line0920at176) (combine_check (x:=16) (y:=32) line0920at192 (combine_check (x:=16) (y:=16) line0920at208 line0920at224))) (combine_check (x:=32) (y:=40) (combine_check (x:=16) (y:=16) line0920at240 line0920at256) (combine_check (x:=16) (y:=24) line0920at272 (combine_check (x:=16) (y:=8) line0920at288 line0920at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0920
