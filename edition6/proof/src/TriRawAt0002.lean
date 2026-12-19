import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0002at0 : checked cache 0 0 2 0 16 = true := by decide +kernel
theorem line0002at16 : checked cache 0 0 2 16 16 = true := by decide +kernel
theorem line0002at32 : checked cache 0 0 2 32 16 = true := by decide +kernel
theorem line0002at48 : checked cache 0 0 2 48 16 = true := by decide +kernel
theorem line0002at64 : checked cache 0 0 2 64 16 = true := by decide +kernel
theorem line0002at80 : checked cache 0 0 2 80 16 = true := by decide +kernel
theorem line0002at96 : checked cache 0 0 2 96 16 = true := by decide +kernel
theorem line0002at112 : checked cache 0 0 2 112 16 = true := by decide +kernel
theorem line0002at128 : checked cache 0 0 2 128 16 = true := by decide +kernel
theorem line0002at144 : checked cache 0 0 2 144 16 = true := by decide +kernel
theorem line0002at160 : checked cache 0 0 2 160 16 = true := by decide +kernel
theorem line0002at176 : checked cache 0 0 2 176 16 = true := by decide +kernel
theorem line0002at192 : checked cache 0 0 2 192 16 = true := by decide +kernel
theorem line0002at208 : checked cache 0 0 2 208 16 = true := by decide +kernel
theorem line0002at224 : checked cache 0 0 2 224 16 = true := by decide +kernel
theorem line0002at240 : checked cache 0 0 2 240 16 = true := by decide +kernel
theorem line0002at256 : checked cache 0 0 2 256 16 = true := by decide +kernel
theorem line0002at272 : checked cache 0 0 2 272 4 = true := by decide +kernel

theorem safe0002 : Passed 0 0 2 :=
  pass_check (k:=276) (combine_check (x:=144) (y:=132) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0002at0 line0002at16) (combine_check (x:=16) (y:=16) line0002at32 line0002at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0002at64 line0002at80) (combine_check (x:=16) (y:=32) line0002at96 (combine_check (x:=16) (y:=16) line0002at112 line0002at128)))) (combine_check (x:=64) (y:=68) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0002at144 line0002at160) (combine_check (x:=16) (y:=16) line0002at176 line0002at192)) (combine_check (x:=32) (y:=36) (combine_check (x:=16) (y:=16) line0002at208 line0002at224) (combine_check (x:=16) (y:=20) line0002at240 (combine_check (x:=16) (y:=4) line0002at256 line0002at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0002
