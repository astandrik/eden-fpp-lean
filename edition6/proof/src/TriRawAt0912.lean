import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0912at0 : checked cache 9 1 2 0 16 = true := by decide +kernel
theorem line0912at16 : checked cache 9 1 2 16 16 = true := by decide +kernel
theorem line0912at32 : checked cache 9 1 2 32 16 = true := by decide +kernel
theorem line0912at48 : checked cache 9 1 2 48 16 = true := by decide +kernel
theorem line0912at64 : checked cache 9 1 2 64 16 = true := by decide +kernel
theorem line0912at80 : checked cache 9 1 2 80 16 = true := by decide +kernel
theorem line0912at96 : checked cache 9 1 2 96 16 = true := by decide +kernel
theorem line0912at112 : checked cache 9 1 2 112 16 = true := by decide +kernel
theorem line0912at128 : checked cache 9 1 2 128 16 = true := by decide +kernel
theorem line0912at144 : checked cache 9 1 2 144 16 = true := by decide +kernel
theorem line0912at160 : checked cache 9 1 2 160 16 = true := by decide +kernel
theorem line0912at176 : checked cache 9 1 2 176 16 = true := by decide +kernel
theorem line0912at192 : checked cache 9 1 2 192 16 = true := by decide +kernel
theorem line0912at208 : checked cache 9 1 2 208 16 = true := by decide +kernel
theorem line0912at224 : checked cache 9 1 2 224 16 = true := by decide +kernel
theorem line0912at240 : checked cache 9 1 2 240 16 = true := by decide +kernel
theorem line0912at256 : checked cache 9 1 2 256 16 = true := by decide +kernel
theorem line0912at272 : checked cache 9 1 2 272 16 = true := by decide +kernel
theorem line0912at288 : checked cache 9 1 2 288 16 = true := by decide +kernel
theorem line0912at304 : checked cache 9 1 2 304 8 = true := by decide +kernel

theorem safe0912 : Passed 9 1 2 :=
  pass_check (k:=312) (combine_check (x:=160) (y:=152) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0912at0 line0912at16) (combine_check (x:=16) (y:=32) line0912at32 (combine_check (x:=16) (y:=16) line0912at48 line0912at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0912at80 line0912at96) (combine_check (x:=16) (y:=32) line0912at112 (combine_check (x:=16) (y:=16) line0912at128 line0912at144)))) (combine_check (x:=80) (y:=72) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0912at160 line0912at176) (combine_check (x:=16) (y:=32) line0912at192 (combine_check (x:=16) (y:=16) line0912at208 line0912at224))) (combine_check (x:=32) (y:=40) (combine_check (x:=16) (y:=16) line0912at240 line0912at256) (combine_check (x:=16) (y:=24) line0912at272 (combine_check (x:=16) (y:=8) line0912at288 line0912at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0912
