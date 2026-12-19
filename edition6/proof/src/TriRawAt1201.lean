import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1201at0 : checked cache 12 0 1 0 16 = true := by decide +kernel
theorem line1201at16 : checked cache 12 0 1 16 16 = true := by decide +kernel
theorem line1201at32 : checked cache 12 0 1 32 16 = true := by decide +kernel
theorem line1201at48 : checked cache 12 0 1 48 16 = true := by decide +kernel
theorem line1201at64 : checked cache 12 0 1 64 16 = true := by decide +kernel
theorem line1201at80 : checked cache 12 0 1 80 16 = true := by decide +kernel
theorem line1201at96 : checked cache 12 0 1 96 16 = true := by decide +kernel
theorem line1201at112 : checked cache 12 0 1 112 16 = true := by decide +kernel
theorem line1201at128 : checked cache 12 0 1 128 16 = true := by decide +kernel
theorem line1201at144 : checked cache 12 0 1 144 16 = true := by decide +kernel
theorem line1201at160 : checked cache 12 0 1 160 16 = true := by decide +kernel
theorem line1201at176 : checked cache 12 0 1 176 16 = true := by decide +kernel
theorem line1201at192 : checked cache 12 0 1 192 16 = true := by decide +kernel
theorem line1201at208 : checked cache 12 0 1 208 16 = true := by decide +kernel
theorem line1201at224 : checked cache 12 0 1 224 16 = true := by decide +kernel
theorem line1201at240 : checked cache 12 0 1 240 16 = true := by decide +kernel
theorem line1201at256 : checked cache 12 0 1 256 16 = true := by decide +kernel
theorem line1201at272 : checked cache 12 0 1 272 16 = true := by decide +kernel
theorem line1201at288 : checked cache 12 0 1 288 16 = true := by decide +kernel
theorem line1201at304 : checked cache 12 0 1 304 16 = true := by decide +kernel
theorem line1201at320 : checked cache 12 0 1 320 4 = true := by decide +kernel

theorem safe1201 : Passed 12 0 1 :=
  pass_check (k:=324) (combine_check (x:=160) (y:=164) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1201at0 line1201at16) (combine_check (x:=16) (y:=32) line1201at32 (combine_check (x:=16) (y:=16) line1201at48 line1201at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1201at80 line1201at96) (combine_check (x:=16) (y:=32) line1201at112 (combine_check (x:=16) (y:=16) line1201at128 line1201at144)))) (combine_check (x:=80) (y:=84) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1201at160 line1201at176) (combine_check (x:=16) (y:=32) line1201at192 (combine_check (x:=16) (y:=16) line1201at208 line1201at224))) (combine_check (x:=48) (y:=36) (combine_check (x:=16) (y:=32) line1201at240 (combine_check (x:=16) (y:=16) line1201at256 line1201at272)) (combine_check (x:=16) (y:=20) line1201at288 (combine_check (x:=16) (y:=4) line1201at304 line1201at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1201
