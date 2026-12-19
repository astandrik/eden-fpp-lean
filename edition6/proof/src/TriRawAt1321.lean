import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1321at0 : checked cache 13 2 1 0 16 = true := by decide +kernel
theorem line1321at16 : checked cache 13 2 1 16 16 = true := by decide +kernel
theorem line1321at32 : checked cache 13 2 1 32 16 = true := by decide +kernel
theorem line1321at48 : checked cache 13 2 1 48 16 = true := by decide +kernel
theorem line1321at64 : checked cache 13 2 1 64 16 = true := by decide +kernel
theorem line1321at80 : checked cache 13 2 1 80 16 = true := by decide +kernel
theorem line1321at96 : checked cache 13 2 1 96 16 = true := by decide +kernel
theorem line1321at112 : checked cache 13 2 1 112 16 = true := by decide +kernel
theorem line1321at128 : checked cache 13 2 1 128 16 = true := by decide +kernel
theorem line1321at144 : checked cache 13 2 1 144 16 = true := by decide +kernel
theorem line1321at160 : checked cache 13 2 1 160 16 = true := by decide +kernel
theorem line1321at176 : checked cache 13 2 1 176 16 = true := by decide +kernel
theorem line1321at192 : checked cache 13 2 1 192 16 = true := by decide +kernel
theorem line1321at208 : checked cache 13 2 1 208 16 = true := by decide +kernel
theorem line1321at224 : checked cache 13 2 1 224 16 = true := by decide +kernel
theorem line1321at240 : checked cache 13 2 1 240 16 = true := by decide +kernel
theorem line1321at256 : checked cache 13 2 1 256 16 = true := by decide +kernel
theorem line1321at272 : checked cache 13 2 1 272 16 = true := by decide +kernel
theorem line1321at288 : checked cache 13 2 1 288 16 = true := by decide +kernel
theorem line1321at304 : checked cache 13 2 1 304 16 = true := by decide +kernel
theorem line1321at320 : checked cache 13 2 1 320 8 = true := by decide +kernel

theorem safe1321 : Passed 13 2 1 :=
  pass_check (k:=328) (combine_check (x:=160) (y:=168) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1321at0 line1321at16) (combine_check (x:=16) (y:=32) line1321at32 (combine_check (x:=16) (y:=16) line1321at48 line1321at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1321at80 line1321at96) (combine_check (x:=16) (y:=32) line1321at112 (combine_check (x:=16) (y:=16) line1321at128 line1321at144)))) (combine_check (x:=80) (y:=88) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1321at160 line1321at176) (combine_check (x:=16) (y:=32) line1321at192 (combine_check (x:=16) (y:=16) line1321at208 line1321at224))) (combine_check (x:=48) (y:=40) (combine_check (x:=16) (y:=32) line1321at240 (combine_check (x:=16) (y:=16) line1321at256 line1321at272)) (combine_check (x:=16) (y:=24) line1321at288 (combine_check (x:=16) (y:=8) line1321at304 line1321at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1321
