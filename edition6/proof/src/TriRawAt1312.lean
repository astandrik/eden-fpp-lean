import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1312at0 : checked cache 13 1 2 0 16 = true := by decide +kernel
theorem line1312at16 : checked cache 13 1 2 16 16 = true := by decide +kernel
theorem line1312at32 : checked cache 13 1 2 32 16 = true := by decide +kernel
theorem line1312at48 : checked cache 13 1 2 48 16 = true := by decide +kernel
theorem line1312at64 : checked cache 13 1 2 64 16 = true := by decide +kernel
theorem line1312at80 : checked cache 13 1 2 80 16 = true := by decide +kernel
theorem line1312at96 : checked cache 13 1 2 96 16 = true := by decide +kernel
theorem line1312at112 : checked cache 13 1 2 112 16 = true := by decide +kernel
theorem line1312at128 : checked cache 13 1 2 128 16 = true := by decide +kernel
theorem line1312at144 : checked cache 13 1 2 144 16 = true := by decide +kernel
theorem line1312at160 : checked cache 13 1 2 160 16 = true := by decide +kernel
theorem line1312at176 : checked cache 13 1 2 176 16 = true := by decide +kernel
theorem line1312at192 : checked cache 13 1 2 192 16 = true := by decide +kernel
theorem line1312at208 : checked cache 13 1 2 208 16 = true := by decide +kernel
theorem line1312at224 : checked cache 13 1 2 224 16 = true := by decide +kernel
theorem line1312at240 : checked cache 13 1 2 240 16 = true := by decide +kernel
theorem line1312at256 : checked cache 13 1 2 256 16 = true := by decide +kernel
theorem line1312at272 : checked cache 13 1 2 272 16 = true := by decide +kernel
theorem line1312at288 : checked cache 13 1 2 288 16 = true := by decide +kernel
theorem line1312at304 : checked cache 13 1 2 304 16 = true := by decide +kernel
theorem line1312at320 : checked cache 13 1 2 320 8 = true := by decide +kernel

theorem safe1312 : Passed 13 1 2 :=
  pass_check (k:=328) (combine_check (x:=160) (y:=168) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1312at0 line1312at16) (combine_check (x:=16) (y:=32) line1312at32 (combine_check (x:=16) (y:=16) line1312at48 line1312at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1312at80 line1312at96) (combine_check (x:=16) (y:=32) line1312at112 (combine_check (x:=16) (y:=16) line1312at128 line1312at144)))) (combine_check (x:=80) (y:=88) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1312at160 line1312at176) (combine_check (x:=16) (y:=32) line1312at192 (combine_check (x:=16) (y:=16) line1312at208 line1312at224))) (combine_check (x:=48) (y:=40) (combine_check (x:=16) (y:=32) line1312at240 (combine_check (x:=16) (y:=16) line1312at256 line1312at272)) (combine_check (x:=16) (y:=24) line1312at288 (combine_check (x:=16) (y:=8) line1312at304 line1312at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1312
