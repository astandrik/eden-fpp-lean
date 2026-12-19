import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1600at0 : checked cache 16 0 0 0 16 = true := by decide +kernel
theorem line1600at16 : checked cache 16 0 0 16 16 = true := by decide +kernel
theorem line1600at32 : checked cache 16 0 0 32 16 = true := by decide +kernel
theorem line1600at48 : checked cache 16 0 0 48 16 = true := by decide +kernel
theorem line1600at64 : checked cache 16 0 0 64 16 = true := by decide +kernel
theorem line1600at80 : checked cache 16 0 0 80 16 = true := by decide +kernel
theorem line1600at96 : checked cache 16 0 0 96 16 = true := by decide +kernel
theorem line1600at112 : checked cache 16 0 0 112 16 = true := by decide +kernel
theorem line1600at128 : checked cache 16 0 0 128 16 = true := by decide +kernel
theorem line1600at144 : checked cache 16 0 0 144 16 = true := by decide +kernel
theorem line1600at160 : checked cache 16 0 0 160 16 = true := by decide +kernel
theorem line1600at176 : checked cache 16 0 0 176 16 = true := by decide +kernel
theorem line1600at192 : checked cache 16 0 0 192 16 = true := by decide +kernel
theorem line1600at208 : checked cache 16 0 0 208 16 = true := by decide +kernel
theorem line1600at224 : checked cache 16 0 0 224 16 = true := by decide +kernel
theorem line1600at240 : checked cache 16 0 0 240 16 = true := by decide +kernel
theorem line1600at256 : checked cache 16 0 0 256 16 = true := by decide +kernel
theorem line1600at272 : checked cache 16 0 0 272 16 = true := by decide +kernel
theorem line1600at288 : checked cache 16 0 0 288 16 = true := by decide +kernel
theorem line1600at304 : checked cache 16 0 0 304 16 = true := by decide +kernel
theorem line1600at320 : checked cache 16 0 0 320 16 = true := by decide +kernel
theorem line1600at336 : checked cache 16 0 0 336 4 = true := by decide +kernel

theorem safe1600 : Passed 16 0 0 :=
  pass_check (k:=340) (combine_check (x:=176) (y:=164) (combine_check (x:=80) (y:=96) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1600at0 line1600at16) (combine_check (x:=16) (y:=32) line1600at32 (combine_check (x:=16) (y:=16) line1600at48 line1600at64))) (combine_check (x:=48) (y:=48) (combine_check (x:=16) (y:=32) line1600at80 (combine_check (x:=16) (y:=16) line1600at96 line1600at112)) (combine_check (x:=16) (y:=32) line1600at128 (combine_check (x:=16) (y:=16) line1600at144 line1600at160)))) (combine_check (x:=80) (y:=84) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1600at176 line1600at192) (combine_check (x:=16) (y:=32) line1600at208 (combine_check (x:=16) (y:=16) line1600at224 line1600at240))) (combine_check (x:=48) (y:=36) (combine_check (x:=16) (y:=32) line1600at256 (combine_check (x:=16) (y:=16) line1600at272 line1600at288)) (combine_check (x:=16) (y:=20) line1600at304 (combine_check (x:=16) (y:=4) line1600at320 line1600at336))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1600
