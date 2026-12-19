import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0201at0 : checked cache 2 0 1 0 16 = true := by decide +kernel
theorem line0201at16 : checked cache 2 0 1 16 16 = true := by decide +kernel
theorem line0201at32 : checked cache 2 0 1 32 16 = true := by decide +kernel
theorem line0201at48 : checked cache 2 0 1 48 16 = true := by decide +kernel
theorem line0201at64 : checked cache 2 0 1 64 16 = true := by decide +kernel
theorem line0201at80 : checked cache 2 0 1 80 16 = true := by decide +kernel
theorem line0201at96 : checked cache 2 0 1 96 16 = true := by decide +kernel
theorem line0201at112 : checked cache 2 0 1 112 16 = true := by decide +kernel
theorem line0201at128 : checked cache 2 0 1 128 16 = true := by decide +kernel
theorem line0201at144 : checked cache 2 0 1 144 16 = true := by decide +kernel
theorem line0201at160 : checked cache 2 0 1 160 16 = true := by decide +kernel
theorem line0201at176 : checked cache 2 0 1 176 16 = true := by decide +kernel
theorem line0201at192 : checked cache 2 0 1 192 16 = true := by decide +kernel
theorem line0201at208 : checked cache 2 0 1 208 16 = true := by decide +kernel
theorem line0201at224 : checked cache 2 0 1 224 16 = true := by decide +kernel
theorem line0201at240 : checked cache 2 0 1 240 16 = true := by decide +kernel
theorem line0201at256 : checked cache 2 0 1 256 16 = true := by decide +kernel
theorem line0201at272 : checked cache 2 0 1 272 12 = true := by decide +kernel

theorem safe0201 : Passed 2 0 1 :=
  pass_check (k:=284) (combine_check (x:=144) (y:=140) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0201at0 line0201at16) (combine_check (x:=16) (y:=16) line0201at32 line0201at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0201at64 line0201at80) (combine_check (x:=16) (y:=32) line0201at96 (combine_check (x:=16) (y:=16) line0201at112 line0201at128)))) (combine_check (x:=64) (y:=76) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0201at144 line0201at160) (combine_check (x:=16) (y:=16) line0201at176 line0201at192)) (combine_check (x:=32) (y:=44) (combine_check (x:=16) (y:=16) line0201at208 line0201at224) (combine_check (x:=16) (y:=28) line0201at240 (combine_check (x:=16) (y:=12) line0201at256 line0201at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0201
