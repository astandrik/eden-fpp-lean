import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1601at0 : checked cache 16 0 1 0 16 = true := by decide +kernel
theorem line1601at16 : checked cache 16 0 1 16 16 = true := by decide +kernel
theorem line1601at32 : checked cache 16 0 1 32 16 = true := by decide +kernel
theorem line1601at48 : checked cache 16 0 1 48 16 = true := by decide +kernel
theorem line1601at64 : checked cache 16 0 1 64 16 = true := by decide +kernel
theorem line1601at80 : checked cache 16 0 1 80 16 = true := by decide +kernel
theorem line1601at96 : checked cache 16 0 1 96 16 = true := by decide +kernel
theorem line1601at112 : checked cache 16 0 1 112 16 = true := by decide +kernel
theorem line1601at128 : checked cache 16 0 1 128 16 = true := by decide +kernel
theorem line1601at144 : checked cache 16 0 1 144 16 = true := by decide +kernel
theorem line1601at160 : checked cache 16 0 1 160 16 = true := by decide +kernel
theorem line1601at176 : checked cache 16 0 1 176 16 = true := by decide +kernel
theorem line1601at192 : checked cache 16 0 1 192 16 = true := by decide +kernel
theorem line1601at208 : checked cache 16 0 1 208 16 = true := by decide +kernel
theorem line1601at224 : checked cache 16 0 1 224 16 = true := by decide +kernel
theorem line1601at240 : checked cache 16 0 1 240 16 = true := by decide +kernel
theorem line1601at256 : checked cache 16 0 1 256 16 = true := by decide +kernel
theorem line1601at272 : checked cache 16 0 1 272 16 = true := by decide +kernel
theorem line1601at288 : checked cache 16 0 1 288 16 = true := by decide +kernel
theorem line1601at304 : checked cache 16 0 1 304 16 = true := by decide +kernel
theorem line1601at320 : checked cache 16 0 1 320 16 = true := by decide +kernel
theorem line1601at336 : checked cache 16 0 1 336 4 = true := by decide +kernel

theorem safe1601 : Passed 16 0 1 :=
  pass_check (k:=340) (combine_check (x:=176) (y:=164) (combine_check (x:=80) (y:=96) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1601at0 line1601at16) (combine_check (x:=16) (y:=32) line1601at32 (combine_check (x:=16) (y:=16) line1601at48 line1601at64))) (combine_check (x:=48) (y:=48) (combine_check (x:=16) (y:=32) line1601at80 (combine_check (x:=16) (y:=16) line1601at96 line1601at112)) (combine_check (x:=16) (y:=32) line1601at128 (combine_check (x:=16) (y:=16) line1601at144 line1601at160)))) (combine_check (x:=80) (y:=84) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1601at176 line1601at192) (combine_check (x:=16) (y:=32) line1601at208 (combine_check (x:=16) (y:=16) line1601at224 line1601at240))) (combine_check (x:=48) (y:=36) (combine_check (x:=16) (y:=32) line1601at256 (combine_check (x:=16) (y:=16) line1601at272 line1601at288)) (combine_check (x:=16) (y:=20) line1601at304 (combine_check (x:=16) (y:=4) line1601at320 line1601at336))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1601
