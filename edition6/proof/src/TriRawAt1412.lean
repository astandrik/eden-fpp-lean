import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1412at0 : checked cache 14 1 2 0 16 = true := by decide +kernel
theorem line1412at16 : checked cache 14 1 2 16 16 = true := by decide +kernel
theorem line1412at32 : checked cache 14 1 2 32 16 = true := by decide +kernel
theorem line1412at48 : checked cache 14 1 2 48 16 = true := by decide +kernel
theorem line1412at64 : checked cache 14 1 2 64 16 = true := by decide +kernel
theorem line1412at80 : checked cache 14 1 2 80 16 = true := by decide +kernel
theorem line1412at96 : checked cache 14 1 2 96 16 = true := by decide +kernel
theorem line1412at112 : checked cache 14 1 2 112 16 = true := by decide +kernel
theorem line1412at128 : checked cache 14 1 2 128 16 = true := by decide +kernel
theorem line1412at144 : checked cache 14 1 2 144 16 = true := by decide +kernel
theorem line1412at160 : checked cache 14 1 2 160 16 = true := by decide +kernel
theorem line1412at176 : checked cache 14 1 2 176 16 = true := by decide +kernel
theorem line1412at192 : checked cache 14 1 2 192 16 = true := by decide +kernel
theorem line1412at208 : checked cache 14 1 2 208 16 = true := by decide +kernel
theorem line1412at224 : checked cache 14 1 2 224 16 = true := by decide +kernel
theorem line1412at240 : checked cache 14 1 2 240 16 = true := by decide +kernel
theorem line1412at256 : checked cache 14 1 2 256 16 = true := by decide +kernel
theorem line1412at272 : checked cache 14 1 2 272 16 = true := by decide +kernel
theorem line1412at288 : checked cache 14 1 2 288 16 = true := by decide +kernel
theorem line1412at304 : checked cache 14 1 2 304 16 = true := by decide +kernel
theorem line1412at320 : checked cache 14 1 2 320 12 = true := by decide +kernel

theorem safe1412 : Passed 14 1 2 :=
  pass_check (k:=332) (combine_check (x:=160) (y:=172) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1412at0 line1412at16) (combine_check (x:=16) (y:=32) line1412at32 (combine_check (x:=16) (y:=16) line1412at48 line1412at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1412at80 line1412at96) (combine_check (x:=16) (y:=32) line1412at112 (combine_check (x:=16) (y:=16) line1412at128 line1412at144)))) (combine_check (x:=80) (y:=92) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1412at160 line1412at176) (combine_check (x:=16) (y:=32) line1412at192 (combine_check (x:=16) (y:=16) line1412at208 line1412at224))) (combine_check (x:=48) (y:=44) (combine_check (x:=16) (y:=32) line1412at240 (combine_check (x:=16) (y:=16) line1412at256 line1412at272)) (combine_check (x:=16) (y:=28) line1412at288 (combine_check (x:=16) (y:=12) line1412at304 line1412at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1412
