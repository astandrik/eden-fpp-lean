import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0211at0 : checked cache 2 1 1 0 16 = true := by decide +kernel
theorem line0211at16 : checked cache 2 1 1 16 16 = true := by decide +kernel
theorem line0211at32 : checked cache 2 1 1 32 16 = true := by decide +kernel
theorem line0211at48 : checked cache 2 1 1 48 16 = true := by decide +kernel
theorem line0211at64 : checked cache 2 1 1 64 16 = true := by decide +kernel
theorem line0211at80 : checked cache 2 1 1 80 16 = true := by decide +kernel
theorem line0211at96 : checked cache 2 1 1 96 16 = true := by decide +kernel
theorem line0211at112 : checked cache 2 1 1 112 16 = true := by decide +kernel
theorem line0211at128 : checked cache 2 1 1 128 16 = true := by decide +kernel
theorem line0211at144 : checked cache 2 1 1 144 16 = true := by decide +kernel
theorem line0211at160 : checked cache 2 1 1 160 16 = true := by decide +kernel
theorem line0211at176 : checked cache 2 1 1 176 16 = true := by decide +kernel
theorem line0211at192 : checked cache 2 1 1 192 16 = true := by decide +kernel
theorem line0211at208 : checked cache 2 1 1 208 16 = true := by decide +kernel
theorem line0211at224 : checked cache 2 1 1 224 16 = true := by decide +kernel
theorem line0211at240 : checked cache 2 1 1 240 16 = true := by decide +kernel
theorem line0211at256 : checked cache 2 1 1 256 16 = true := by decide +kernel
theorem line0211at272 : checked cache 2 1 1 272 12 = true := by decide +kernel

theorem safe0211 : Passed 2 1 1 :=
  pass_check (k:=284) (combine_check (x:=144) (y:=140) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0211at0 line0211at16) (combine_check (x:=16) (y:=16) line0211at32 line0211at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0211at64 line0211at80) (combine_check (x:=16) (y:=32) line0211at96 (combine_check (x:=16) (y:=16) line0211at112 line0211at128)))) (combine_check (x:=64) (y:=76) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0211at144 line0211at160) (combine_check (x:=16) (y:=16) line0211at176 line0211at192)) (combine_check (x:=32) (y:=44) (combine_check (x:=16) (y:=16) line0211at208 line0211at224) (combine_check (x:=16) (y:=28) line0211at240 (combine_check (x:=16) (y:=12) line0211at256 line0211at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0211
