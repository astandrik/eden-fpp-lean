import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1210at0 : checked cache 12 1 0 0 16 = true := by decide +kernel
theorem line1210at16 : checked cache 12 1 0 16 16 = true := by decide +kernel
theorem line1210at32 : checked cache 12 1 0 32 16 = true := by decide +kernel
theorem line1210at48 : checked cache 12 1 0 48 16 = true := by decide +kernel
theorem line1210at64 : checked cache 12 1 0 64 16 = true := by decide +kernel
theorem line1210at80 : checked cache 12 1 0 80 16 = true := by decide +kernel
theorem line1210at96 : checked cache 12 1 0 96 16 = true := by decide +kernel
theorem line1210at112 : checked cache 12 1 0 112 16 = true := by decide +kernel
theorem line1210at128 : checked cache 12 1 0 128 16 = true := by decide +kernel
theorem line1210at144 : checked cache 12 1 0 144 16 = true := by decide +kernel
theorem line1210at160 : checked cache 12 1 0 160 16 = true := by decide +kernel
theorem line1210at176 : checked cache 12 1 0 176 16 = true := by decide +kernel
theorem line1210at192 : checked cache 12 1 0 192 16 = true := by decide +kernel
theorem line1210at208 : checked cache 12 1 0 208 16 = true := by decide +kernel
theorem line1210at224 : checked cache 12 1 0 224 16 = true := by decide +kernel
theorem line1210at240 : checked cache 12 1 0 240 16 = true := by decide +kernel
theorem line1210at256 : checked cache 12 1 0 256 16 = true := by decide +kernel
theorem line1210at272 : checked cache 12 1 0 272 16 = true := by decide +kernel
theorem line1210at288 : checked cache 12 1 0 288 16 = true := by decide +kernel
theorem line1210at304 : checked cache 12 1 0 304 16 = true := by decide +kernel
theorem line1210at320 : checked cache 12 1 0 320 4 = true := by decide +kernel

theorem safe1210 : Passed 12 1 0 :=
  pass_check (k:=324) (combine_check (x:=160) (y:=164) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1210at0 line1210at16) (combine_check (x:=16) (y:=32) line1210at32 (combine_check (x:=16) (y:=16) line1210at48 line1210at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1210at80 line1210at96) (combine_check (x:=16) (y:=32) line1210at112 (combine_check (x:=16) (y:=16) line1210at128 line1210at144)))) (combine_check (x:=80) (y:=84) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1210at160 line1210at176) (combine_check (x:=16) (y:=32) line1210at192 (combine_check (x:=16) (y:=16) line1210at208 line1210at224))) (combine_check (x:=48) (y:=36) (combine_check (x:=16) (y:=32) line1210at240 (combine_check (x:=16) (y:=16) line1210at256 line1210at272)) (combine_check (x:=16) (y:=20) line1210at288 (combine_check (x:=16) (y:=4) line1210at304 line1210at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1210
