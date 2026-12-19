import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1300at0 : checked cache 13 0 0 0 16 = true := by decide +kernel
theorem line1300at16 : checked cache 13 0 0 16 16 = true := by decide +kernel
theorem line1300at32 : checked cache 13 0 0 32 16 = true := by decide +kernel
theorem line1300at48 : checked cache 13 0 0 48 16 = true := by decide +kernel
theorem line1300at64 : checked cache 13 0 0 64 16 = true := by decide +kernel
theorem line1300at80 : checked cache 13 0 0 80 16 = true := by decide +kernel
theorem line1300at96 : checked cache 13 0 0 96 16 = true := by decide +kernel
theorem line1300at112 : checked cache 13 0 0 112 16 = true := by decide +kernel
theorem line1300at128 : checked cache 13 0 0 128 16 = true := by decide +kernel
theorem line1300at144 : checked cache 13 0 0 144 16 = true := by decide +kernel
theorem line1300at160 : checked cache 13 0 0 160 16 = true := by decide +kernel
theorem line1300at176 : checked cache 13 0 0 176 16 = true := by decide +kernel
theorem line1300at192 : checked cache 13 0 0 192 16 = true := by decide +kernel
theorem line1300at208 : checked cache 13 0 0 208 16 = true := by decide +kernel
theorem line1300at224 : checked cache 13 0 0 224 16 = true := by decide +kernel
theorem line1300at240 : checked cache 13 0 0 240 16 = true := by decide +kernel
theorem line1300at256 : checked cache 13 0 0 256 16 = true := by decide +kernel
theorem line1300at272 : checked cache 13 0 0 272 16 = true := by decide +kernel
theorem line1300at288 : checked cache 13 0 0 288 16 = true := by decide +kernel
theorem line1300at304 : checked cache 13 0 0 304 16 = true := by decide +kernel
theorem line1300at320 : checked cache 13 0 0 320 8 = true := by decide +kernel

theorem safe1300 : Passed 13 0 0 :=
  pass_check (k:=328) (combine_check (x:=160) (y:=168) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1300at0 line1300at16) (combine_check (x:=16) (y:=32) line1300at32 (combine_check (x:=16) (y:=16) line1300at48 line1300at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1300at80 line1300at96) (combine_check (x:=16) (y:=32) line1300at112 (combine_check (x:=16) (y:=16) line1300at128 line1300at144)))) (combine_check (x:=80) (y:=88) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1300at160 line1300at176) (combine_check (x:=16) (y:=32) line1300at192 (combine_check (x:=16) (y:=16) line1300at208 line1300at224))) (combine_check (x:=48) (y:=40) (combine_check (x:=16) (y:=32) line1300at240 (combine_check (x:=16) (y:=16) line1300at256 line1300at272)) (combine_check (x:=16) (y:=24) line1300at288 (combine_check (x:=16) (y:=8) line1300at304 line1300at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1300
