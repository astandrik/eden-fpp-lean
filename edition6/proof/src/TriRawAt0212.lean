import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0212at0 : checked cache 2 1 2 0 16 = true := by decide +kernel
theorem line0212at16 : checked cache 2 1 2 16 16 = true := by decide +kernel
theorem line0212at32 : checked cache 2 1 2 32 16 = true := by decide +kernel
theorem line0212at48 : checked cache 2 1 2 48 16 = true := by decide +kernel
theorem line0212at64 : checked cache 2 1 2 64 16 = true := by decide +kernel
theorem line0212at80 : checked cache 2 1 2 80 16 = true := by decide +kernel
theorem line0212at96 : checked cache 2 1 2 96 16 = true := by decide +kernel
theorem line0212at112 : checked cache 2 1 2 112 16 = true := by decide +kernel
theorem line0212at128 : checked cache 2 1 2 128 16 = true := by decide +kernel
theorem line0212at144 : checked cache 2 1 2 144 16 = true := by decide +kernel
theorem line0212at160 : checked cache 2 1 2 160 16 = true := by decide +kernel
theorem line0212at176 : checked cache 2 1 2 176 16 = true := by decide +kernel
theorem line0212at192 : checked cache 2 1 2 192 16 = true := by decide +kernel
theorem line0212at208 : checked cache 2 1 2 208 16 = true := by decide +kernel
theorem line0212at224 : checked cache 2 1 2 224 16 = true := by decide +kernel
theorem line0212at240 : checked cache 2 1 2 240 16 = true := by decide +kernel
theorem line0212at256 : checked cache 2 1 2 256 16 = true := by decide +kernel
theorem line0212at272 : checked cache 2 1 2 272 12 = true := by decide +kernel

theorem safe0212 : Passed 2 1 2 :=
  pass_check (k:=284) (combine_check (x:=144) (y:=140) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0212at0 line0212at16) (combine_check (x:=16) (y:=16) line0212at32 line0212at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0212at64 line0212at80) (combine_check (x:=16) (y:=32) line0212at96 (combine_check (x:=16) (y:=16) line0212at112 line0212at128)))) (combine_check (x:=64) (y:=76) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0212at144 line0212at160) (combine_check (x:=16) (y:=16) line0212at176 line0212at192)) (combine_check (x:=32) (y:=44) (combine_check (x:=16) (y:=16) line0212at208 line0212at224) (combine_check (x:=16) (y:=28) line0212at240 (combine_check (x:=16) (y:=12) line0212at256 line0212at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0212
