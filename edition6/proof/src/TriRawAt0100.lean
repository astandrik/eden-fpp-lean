import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0100at0 : checked cache 1 0 0 0 16 = true := by decide +kernel
theorem line0100at16 : checked cache 1 0 0 16 16 = true := by decide +kernel
theorem line0100at32 : checked cache 1 0 0 32 16 = true := by decide +kernel
theorem line0100at48 : checked cache 1 0 0 48 16 = true := by decide +kernel
theorem line0100at64 : checked cache 1 0 0 64 16 = true := by decide +kernel
theorem line0100at80 : checked cache 1 0 0 80 16 = true := by decide +kernel
theorem line0100at96 : checked cache 1 0 0 96 16 = true := by decide +kernel
theorem line0100at112 : checked cache 1 0 0 112 16 = true := by decide +kernel
theorem line0100at128 : checked cache 1 0 0 128 16 = true := by decide +kernel
theorem line0100at144 : checked cache 1 0 0 144 16 = true := by decide +kernel
theorem line0100at160 : checked cache 1 0 0 160 16 = true := by decide +kernel
theorem line0100at176 : checked cache 1 0 0 176 16 = true := by decide +kernel
theorem line0100at192 : checked cache 1 0 0 192 16 = true := by decide +kernel
theorem line0100at208 : checked cache 1 0 0 208 16 = true := by decide +kernel
theorem line0100at224 : checked cache 1 0 0 224 16 = true := by decide +kernel
theorem line0100at240 : checked cache 1 0 0 240 16 = true := by decide +kernel
theorem line0100at256 : checked cache 1 0 0 256 16 = true := by decide +kernel
theorem line0100at272 : checked cache 1 0 0 272 8 = true := by decide +kernel

theorem safe0100 : Passed 1 0 0 :=
  pass_check (k:=280) (combine_check (x:=144) (y:=136) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0100at0 line0100at16) (combine_check (x:=16) (y:=16) line0100at32 line0100at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0100at64 line0100at80) (combine_check (x:=16) (y:=32) line0100at96 (combine_check (x:=16) (y:=16) line0100at112 line0100at128)))) (combine_check (x:=64) (y:=72) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0100at144 line0100at160) (combine_check (x:=16) (y:=16) line0100at176 line0100at192)) (combine_check (x:=32) (y:=40) (combine_check (x:=16) (y:=16) line0100at208 line0100at224) (combine_check (x:=16) (y:=24) line0100at240 (combine_check (x:=16) (y:=8) line0100at256 line0100at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0100
