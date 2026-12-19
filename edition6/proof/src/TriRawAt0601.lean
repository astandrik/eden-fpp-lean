import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0601at0 : checked cache 6 0 1 0 16 = true := by decide +kernel
theorem line0601at16 : checked cache 6 0 1 16 16 = true := by decide +kernel
theorem line0601at32 : checked cache 6 0 1 32 16 = true := by decide +kernel
theorem line0601at48 : checked cache 6 0 1 48 16 = true := by decide +kernel
theorem line0601at64 : checked cache 6 0 1 64 16 = true := by decide +kernel
theorem line0601at80 : checked cache 6 0 1 80 16 = true := by decide +kernel
theorem line0601at96 : checked cache 6 0 1 96 16 = true := by decide +kernel
theorem line0601at112 : checked cache 6 0 1 112 16 = true := by decide +kernel
theorem line0601at128 : checked cache 6 0 1 128 16 = true := by decide +kernel
theorem line0601at144 : checked cache 6 0 1 144 16 = true := by decide +kernel
theorem line0601at160 : checked cache 6 0 1 160 16 = true := by decide +kernel
theorem line0601at176 : checked cache 6 0 1 176 16 = true := by decide +kernel
theorem line0601at192 : checked cache 6 0 1 192 16 = true := by decide +kernel
theorem line0601at208 : checked cache 6 0 1 208 16 = true := by decide +kernel
theorem line0601at224 : checked cache 6 0 1 224 16 = true := by decide +kernel
theorem line0601at240 : checked cache 6 0 1 240 16 = true := by decide +kernel
theorem line0601at256 : checked cache 6 0 1 256 16 = true := by decide +kernel
theorem line0601at272 : checked cache 6 0 1 272 16 = true := by decide +kernel
theorem line0601at288 : checked cache 6 0 1 288 12 = true := by decide +kernel

theorem safe0601 : Passed 6 0 1 :=
  pass_check (k:=300) (combine_check (x:=144) (y:=156) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0601at0 line0601at16) (combine_check (x:=16) (y:=16) line0601at32 line0601at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0601at64 line0601at80) (combine_check (x:=16) (y:=32) line0601at96 (combine_check (x:=16) (y:=16) line0601at112 line0601at128)))) (combine_check (x:=80) (y:=76) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0601at144 line0601at160) (combine_check (x:=16) (y:=32) line0601at176 (combine_check (x:=16) (y:=16) line0601at192 line0601at208))) (combine_check (x:=32) (y:=44) (combine_check (x:=16) (y:=16) line0601at224 line0601at240) (combine_check (x:=16) (y:=28) line0601at256 (combine_check (x:=16) (y:=12) line0601at272 line0601at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0601
