import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0220at0 : checked cache 2 2 0 0 16 = true := by decide +kernel
theorem line0220at16 : checked cache 2 2 0 16 16 = true := by decide +kernel
theorem line0220at32 : checked cache 2 2 0 32 16 = true := by decide +kernel
theorem line0220at48 : checked cache 2 2 0 48 16 = true := by decide +kernel
theorem line0220at64 : checked cache 2 2 0 64 16 = true := by decide +kernel
theorem line0220at80 : checked cache 2 2 0 80 16 = true := by decide +kernel
theorem line0220at96 : checked cache 2 2 0 96 16 = true := by decide +kernel
theorem line0220at112 : checked cache 2 2 0 112 16 = true := by decide +kernel
theorem line0220at128 : checked cache 2 2 0 128 16 = true := by decide +kernel
theorem line0220at144 : checked cache 2 2 0 144 16 = true := by decide +kernel
theorem line0220at160 : checked cache 2 2 0 160 16 = true := by decide +kernel
theorem line0220at176 : checked cache 2 2 0 176 16 = true := by decide +kernel
theorem line0220at192 : checked cache 2 2 0 192 16 = true := by decide +kernel
theorem line0220at208 : checked cache 2 2 0 208 16 = true := by decide +kernel
theorem line0220at224 : checked cache 2 2 0 224 16 = true := by decide +kernel
theorem line0220at240 : checked cache 2 2 0 240 16 = true := by decide +kernel
theorem line0220at256 : checked cache 2 2 0 256 16 = true := by decide +kernel
theorem line0220at272 : checked cache 2 2 0 272 12 = true := by decide +kernel

theorem safe0220 : Passed 2 2 0 :=
  pass_check (k:=284) (combine_check (x:=144) (y:=140) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0220at0 line0220at16) (combine_check (x:=16) (y:=16) line0220at32 line0220at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0220at64 line0220at80) (combine_check (x:=16) (y:=32) line0220at96 (combine_check (x:=16) (y:=16) line0220at112 line0220at128)))) (combine_check (x:=64) (y:=76) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0220at144 line0220at160) (combine_check (x:=16) (y:=16) line0220at176 line0220at192)) (combine_check (x:=32) (y:=44) (combine_check (x:=16) (y:=16) line0220at208 line0220at224) (combine_check (x:=16) (y:=28) line0220at240 (combine_check (x:=16) (y:=12) line0220at256 line0220at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0220
