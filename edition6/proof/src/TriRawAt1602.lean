import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1602at0 : checked cache 16 0 2 0 16 = true := by decide +kernel
theorem line1602at16 : checked cache 16 0 2 16 16 = true := by decide +kernel
theorem line1602at32 : checked cache 16 0 2 32 16 = true := by decide +kernel
theorem line1602at48 : checked cache 16 0 2 48 16 = true := by decide +kernel
theorem line1602at64 : checked cache 16 0 2 64 16 = true := by decide +kernel
theorem line1602at80 : checked cache 16 0 2 80 16 = true := by decide +kernel
theorem line1602at96 : checked cache 16 0 2 96 16 = true := by decide +kernel
theorem line1602at112 : checked cache 16 0 2 112 16 = true := by decide +kernel
theorem line1602at128 : checked cache 16 0 2 128 16 = true := by decide +kernel
theorem line1602at144 : checked cache 16 0 2 144 16 = true := by decide +kernel
theorem line1602at160 : checked cache 16 0 2 160 16 = true := by decide +kernel
theorem line1602at176 : checked cache 16 0 2 176 16 = true := by decide +kernel
theorem line1602at192 : checked cache 16 0 2 192 16 = true := by decide +kernel
theorem line1602at208 : checked cache 16 0 2 208 16 = true := by decide +kernel
theorem line1602at224 : checked cache 16 0 2 224 16 = true := by decide +kernel
theorem line1602at240 : checked cache 16 0 2 240 16 = true := by decide +kernel
theorem line1602at256 : checked cache 16 0 2 256 16 = true := by decide +kernel
theorem line1602at272 : checked cache 16 0 2 272 16 = true := by decide +kernel
theorem line1602at288 : checked cache 16 0 2 288 16 = true := by decide +kernel
theorem line1602at304 : checked cache 16 0 2 304 16 = true := by decide +kernel
theorem line1602at320 : checked cache 16 0 2 320 16 = true := by decide +kernel
theorem line1602at336 : checked cache 16 0 2 336 4 = true := by decide +kernel

theorem safe1602 : Passed 16 0 2 :=
  pass_check (k:=340) (combine_check (x:=176) (y:=164) (combine_check (x:=80) (y:=96) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1602at0 line1602at16) (combine_check (x:=16) (y:=32) line1602at32 (combine_check (x:=16) (y:=16) line1602at48 line1602at64))) (combine_check (x:=48) (y:=48) (combine_check (x:=16) (y:=32) line1602at80 (combine_check (x:=16) (y:=16) line1602at96 line1602at112)) (combine_check (x:=16) (y:=32) line1602at128 (combine_check (x:=16) (y:=16) line1602at144 line1602at160)))) (combine_check (x:=80) (y:=84) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1602at176 line1602at192) (combine_check (x:=16) (y:=32) line1602at208 (combine_check (x:=16) (y:=16) line1602at224 line1602at240))) (combine_check (x:=48) (y:=36) (combine_check (x:=16) (y:=32) line1602at256 (combine_check (x:=16) (y:=16) line1602at272 line1602at288)) (combine_check (x:=16) (y:=20) line1602at304 (combine_check (x:=16) (y:=4) line1602at320 line1602at336))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1602
