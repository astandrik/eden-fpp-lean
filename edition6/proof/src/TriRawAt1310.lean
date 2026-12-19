import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1310at0 : checked cache 13 1 0 0 16 = true := by decide +kernel
theorem line1310at16 : checked cache 13 1 0 16 16 = true := by decide +kernel
theorem line1310at32 : checked cache 13 1 0 32 16 = true := by decide +kernel
theorem line1310at48 : checked cache 13 1 0 48 16 = true := by decide +kernel
theorem line1310at64 : checked cache 13 1 0 64 16 = true := by decide +kernel
theorem line1310at80 : checked cache 13 1 0 80 16 = true := by decide +kernel
theorem line1310at96 : checked cache 13 1 0 96 16 = true := by decide +kernel
theorem line1310at112 : checked cache 13 1 0 112 16 = true := by decide +kernel
theorem line1310at128 : checked cache 13 1 0 128 16 = true := by decide +kernel
theorem line1310at144 : checked cache 13 1 0 144 16 = true := by decide +kernel
theorem line1310at160 : checked cache 13 1 0 160 16 = true := by decide +kernel
theorem line1310at176 : checked cache 13 1 0 176 16 = true := by decide +kernel
theorem line1310at192 : checked cache 13 1 0 192 16 = true := by decide +kernel
theorem line1310at208 : checked cache 13 1 0 208 16 = true := by decide +kernel
theorem line1310at224 : checked cache 13 1 0 224 16 = true := by decide +kernel
theorem line1310at240 : checked cache 13 1 0 240 16 = true := by decide +kernel
theorem line1310at256 : checked cache 13 1 0 256 16 = true := by decide +kernel
theorem line1310at272 : checked cache 13 1 0 272 16 = true := by decide +kernel
theorem line1310at288 : checked cache 13 1 0 288 16 = true := by decide +kernel
theorem line1310at304 : checked cache 13 1 0 304 16 = true := by decide +kernel
theorem line1310at320 : checked cache 13 1 0 320 8 = true := by decide +kernel

theorem safe1310 : Passed 13 1 0 :=
  pass_check (k:=328) (combine_check (x:=160) (y:=168) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1310at0 line1310at16) (combine_check (x:=16) (y:=32) line1310at32 (combine_check (x:=16) (y:=16) line1310at48 line1310at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1310at80 line1310at96) (combine_check (x:=16) (y:=32) line1310at112 (combine_check (x:=16) (y:=16) line1310at128 line1310at144)))) (combine_check (x:=80) (y:=88) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1310at160 line1310at176) (combine_check (x:=16) (y:=32) line1310at192 (combine_check (x:=16) (y:=16) line1310at208 line1310at224))) (combine_check (x:=48) (y:=40) (combine_check (x:=16) (y:=32) line1310at240 (combine_check (x:=16) (y:=16) line1310at256 line1310at272)) (combine_check (x:=16) (y:=24) line1310at288 (combine_check (x:=16) (y:=8) line1310at304 line1310at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1310
