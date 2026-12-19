import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0901at0 : checked cache 9 0 1 0 16 = true := by decide +kernel
theorem line0901at16 : checked cache 9 0 1 16 16 = true := by decide +kernel
theorem line0901at32 : checked cache 9 0 1 32 16 = true := by decide +kernel
theorem line0901at48 : checked cache 9 0 1 48 16 = true := by decide +kernel
theorem line0901at64 : checked cache 9 0 1 64 16 = true := by decide +kernel
theorem line0901at80 : checked cache 9 0 1 80 16 = true := by decide +kernel
theorem line0901at96 : checked cache 9 0 1 96 16 = true := by decide +kernel
theorem line0901at112 : checked cache 9 0 1 112 16 = true := by decide +kernel
theorem line0901at128 : checked cache 9 0 1 128 16 = true := by decide +kernel
theorem line0901at144 : checked cache 9 0 1 144 16 = true := by decide +kernel
theorem line0901at160 : checked cache 9 0 1 160 16 = true := by decide +kernel
theorem line0901at176 : checked cache 9 0 1 176 16 = true := by decide +kernel
theorem line0901at192 : checked cache 9 0 1 192 16 = true := by decide +kernel
theorem line0901at208 : checked cache 9 0 1 208 16 = true := by decide +kernel
theorem line0901at224 : checked cache 9 0 1 224 16 = true := by decide +kernel
theorem line0901at240 : checked cache 9 0 1 240 16 = true := by decide +kernel
theorem line0901at256 : checked cache 9 0 1 256 16 = true := by decide +kernel
theorem line0901at272 : checked cache 9 0 1 272 16 = true := by decide +kernel
theorem line0901at288 : checked cache 9 0 1 288 16 = true := by decide +kernel
theorem line0901at304 : checked cache 9 0 1 304 8 = true := by decide +kernel

theorem safe0901 : Passed 9 0 1 :=
  pass_check (k:=312) (combine_check (x:=160) (y:=152) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0901at0 line0901at16) (combine_check (x:=16) (y:=32) line0901at32 (combine_check (x:=16) (y:=16) line0901at48 line0901at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0901at80 line0901at96) (combine_check (x:=16) (y:=32) line0901at112 (combine_check (x:=16) (y:=16) line0901at128 line0901at144)))) (combine_check (x:=80) (y:=72) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0901at160 line0901at176) (combine_check (x:=16) (y:=32) line0901at192 (combine_check (x:=16) (y:=16) line0901at208 line0901at224))) (combine_check (x:=32) (y:=40) (combine_check (x:=16) (y:=16) line0901at240 line0901at256) (combine_check (x:=16) (y:=24) line0901at272 (combine_check (x:=16) (y:=8) line0901at288 line0901at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0901
