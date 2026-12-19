import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0910at0 : checked cache 9 1 0 0 16 = true := by decide +kernel
theorem line0910at16 : checked cache 9 1 0 16 16 = true := by decide +kernel
theorem line0910at32 : checked cache 9 1 0 32 16 = true := by decide +kernel
theorem line0910at48 : checked cache 9 1 0 48 16 = true := by decide +kernel
theorem line0910at64 : checked cache 9 1 0 64 16 = true := by decide +kernel
theorem line0910at80 : checked cache 9 1 0 80 16 = true := by decide +kernel
theorem line0910at96 : checked cache 9 1 0 96 16 = true := by decide +kernel
theorem line0910at112 : checked cache 9 1 0 112 16 = true := by decide +kernel
theorem line0910at128 : checked cache 9 1 0 128 16 = true := by decide +kernel
theorem line0910at144 : checked cache 9 1 0 144 16 = true := by decide +kernel
theorem line0910at160 : checked cache 9 1 0 160 16 = true := by decide +kernel
theorem line0910at176 : checked cache 9 1 0 176 16 = true := by decide +kernel
theorem line0910at192 : checked cache 9 1 0 192 16 = true := by decide +kernel
theorem line0910at208 : checked cache 9 1 0 208 16 = true := by decide +kernel
theorem line0910at224 : checked cache 9 1 0 224 16 = true := by decide +kernel
theorem line0910at240 : checked cache 9 1 0 240 16 = true := by decide +kernel
theorem line0910at256 : checked cache 9 1 0 256 16 = true := by decide +kernel
theorem line0910at272 : checked cache 9 1 0 272 16 = true := by decide +kernel
theorem line0910at288 : checked cache 9 1 0 288 16 = true := by decide +kernel
theorem line0910at304 : checked cache 9 1 0 304 8 = true := by decide +kernel

theorem safe0910 : Passed 9 1 0 :=
  pass_check (k:=312) (combine_check (x:=160) (y:=152) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0910at0 line0910at16) (combine_check (x:=16) (y:=32) line0910at32 (combine_check (x:=16) (y:=16) line0910at48 line0910at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0910at80 line0910at96) (combine_check (x:=16) (y:=32) line0910at112 (combine_check (x:=16) (y:=16) line0910at128 line0910at144)))) (combine_check (x:=80) (y:=72) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0910at160 line0910at176) (combine_check (x:=16) (y:=32) line0910at192 (combine_check (x:=16) (y:=16) line0910at208 line0910at224))) (combine_check (x:=32) (y:=40) (combine_check (x:=16) (y:=16) line0910at240 line0910at256) (combine_check (x:=16) (y:=24) line0910at272 (combine_check (x:=16) (y:=8) line0910at288 line0910at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0910
