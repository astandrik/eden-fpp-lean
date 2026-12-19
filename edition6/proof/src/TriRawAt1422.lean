import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1422at0 : checked cache 14 2 2 0 16 = true := by decide +kernel
theorem line1422at16 : checked cache 14 2 2 16 16 = true := by decide +kernel
theorem line1422at32 : checked cache 14 2 2 32 16 = true := by decide +kernel
theorem line1422at48 : checked cache 14 2 2 48 16 = true := by decide +kernel
theorem line1422at64 : checked cache 14 2 2 64 16 = true := by decide +kernel
theorem line1422at80 : checked cache 14 2 2 80 16 = true := by decide +kernel
theorem line1422at96 : checked cache 14 2 2 96 16 = true := by decide +kernel
theorem line1422at112 : checked cache 14 2 2 112 16 = true := by decide +kernel
theorem line1422at128 : checked cache 14 2 2 128 16 = true := by decide +kernel
theorem line1422at144 : checked cache 14 2 2 144 16 = true := by decide +kernel
theorem line1422at160 : checked cache 14 2 2 160 16 = true := by decide +kernel
theorem line1422at176 : checked cache 14 2 2 176 16 = true := by decide +kernel
theorem line1422at192 : checked cache 14 2 2 192 16 = true := by decide +kernel
theorem line1422at208 : checked cache 14 2 2 208 16 = true := by decide +kernel
theorem line1422at224 : checked cache 14 2 2 224 16 = true := by decide +kernel
theorem line1422at240 : checked cache 14 2 2 240 16 = true := by decide +kernel
theorem line1422at256 : checked cache 14 2 2 256 16 = true := by decide +kernel
theorem line1422at272 : checked cache 14 2 2 272 16 = true := by decide +kernel
theorem line1422at288 : checked cache 14 2 2 288 16 = true := by decide +kernel
theorem line1422at304 : checked cache 14 2 2 304 16 = true := by decide +kernel
theorem line1422at320 : checked cache 14 2 2 320 12 = true := by decide +kernel

theorem safe1422 : Passed 14 2 2 :=
  pass_check (k:=332) (combine_check (x:=160) (y:=172) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1422at0 line1422at16) (combine_check (x:=16) (y:=32) line1422at32 (combine_check (x:=16) (y:=16) line1422at48 line1422at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1422at80 line1422at96) (combine_check (x:=16) (y:=32) line1422at112 (combine_check (x:=16) (y:=16) line1422at128 line1422at144)))) (combine_check (x:=80) (y:=92) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1422at160 line1422at176) (combine_check (x:=16) (y:=32) line1422at192 (combine_check (x:=16) (y:=16) line1422at208 line1422at224))) (combine_check (x:=48) (y:=44) (combine_check (x:=16) (y:=32) line1422at240 (combine_check (x:=16) (y:=16) line1422at256 line1422at272)) (combine_check (x:=16) (y:=28) line1422at288 (combine_check (x:=16) (y:=12) line1422at304 line1422at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1422
