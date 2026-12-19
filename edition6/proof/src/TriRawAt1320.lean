import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1320at0 : checked cache 13 2 0 0 16 = true := by decide +kernel
theorem line1320at16 : checked cache 13 2 0 16 16 = true := by decide +kernel
theorem line1320at32 : checked cache 13 2 0 32 16 = true := by decide +kernel
theorem line1320at48 : checked cache 13 2 0 48 16 = true := by decide +kernel
theorem line1320at64 : checked cache 13 2 0 64 16 = true := by decide +kernel
theorem line1320at80 : checked cache 13 2 0 80 16 = true := by decide +kernel
theorem line1320at96 : checked cache 13 2 0 96 16 = true := by decide +kernel
theorem line1320at112 : checked cache 13 2 0 112 16 = true := by decide +kernel
theorem line1320at128 : checked cache 13 2 0 128 16 = true := by decide +kernel
theorem line1320at144 : checked cache 13 2 0 144 16 = true := by decide +kernel
theorem line1320at160 : checked cache 13 2 0 160 16 = true := by decide +kernel
theorem line1320at176 : checked cache 13 2 0 176 16 = true := by decide +kernel
theorem line1320at192 : checked cache 13 2 0 192 16 = true := by decide +kernel
theorem line1320at208 : checked cache 13 2 0 208 16 = true := by decide +kernel
theorem line1320at224 : checked cache 13 2 0 224 16 = true := by decide +kernel
theorem line1320at240 : checked cache 13 2 0 240 16 = true := by decide +kernel
theorem line1320at256 : checked cache 13 2 0 256 16 = true := by decide +kernel
theorem line1320at272 : checked cache 13 2 0 272 16 = true := by decide +kernel
theorem line1320at288 : checked cache 13 2 0 288 16 = true := by decide +kernel
theorem line1320at304 : checked cache 13 2 0 304 16 = true := by decide +kernel
theorem line1320at320 : checked cache 13 2 0 320 8 = true := by decide +kernel

theorem safe1320 : Passed 13 2 0 :=
  pass_check (k:=328) (combine_check (x:=160) (y:=168) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1320at0 line1320at16) (combine_check (x:=16) (y:=32) line1320at32 (combine_check (x:=16) (y:=16) line1320at48 line1320at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1320at80 line1320at96) (combine_check (x:=16) (y:=32) line1320at112 (combine_check (x:=16) (y:=16) line1320at128 line1320at144)))) (combine_check (x:=80) (y:=88) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1320at160 line1320at176) (combine_check (x:=16) (y:=32) line1320at192 (combine_check (x:=16) (y:=16) line1320at208 line1320at224))) (combine_check (x:=48) (y:=40) (combine_check (x:=16) (y:=32) line1320at240 (combine_check (x:=16) (y:=16) line1320at256 line1320at272)) (combine_check (x:=16) (y:=24) line1320at288 (combine_check (x:=16) (y:=8) line1320at304 line1320at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1320
