import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0011at0 : checked cache 0 1 1 0 16 = true := by decide +kernel
theorem line0011at16 : checked cache 0 1 1 16 16 = true := by decide +kernel
theorem line0011at32 : checked cache 0 1 1 32 16 = true := by decide +kernel
theorem line0011at48 : checked cache 0 1 1 48 16 = true := by decide +kernel
theorem line0011at64 : checked cache 0 1 1 64 16 = true := by decide +kernel
theorem line0011at80 : checked cache 0 1 1 80 16 = true := by decide +kernel
theorem line0011at96 : checked cache 0 1 1 96 16 = true := by decide +kernel
theorem line0011at112 : checked cache 0 1 1 112 16 = true := by decide +kernel
theorem line0011at128 : checked cache 0 1 1 128 16 = true := by decide +kernel
theorem line0011at144 : checked cache 0 1 1 144 16 = true := by decide +kernel
theorem line0011at160 : checked cache 0 1 1 160 16 = true := by decide +kernel
theorem line0011at176 : checked cache 0 1 1 176 16 = true := by decide +kernel
theorem line0011at192 : checked cache 0 1 1 192 16 = true := by decide +kernel
theorem line0011at208 : checked cache 0 1 1 208 16 = true := by decide +kernel
theorem line0011at224 : checked cache 0 1 1 224 16 = true := by decide +kernel
theorem line0011at240 : checked cache 0 1 1 240 16 = true := by decide +kernel
theorem line0011at256 : checked cache 0 1 1 256 16 = true := by decide +kernel
theorem line0011at272 : checked cache 0 1 1 272 4 = true := by decide +kernel

theorem safe0011 : Passed 0 1 1 :=
  pass_check (k:=276) (combine_check (x:=144) (y:=132) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0011at0 line0011at16) (combine_check (x:=16) (y:=16) line0011at32 line0011at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0011at64 line0011at80) (combine_check (x:=16) (y:=32) line0011at96 (combine_check (x:=16) (y:=16) line0011at112 line0011at128)))) (combine_check (x:=64) (y:=68) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0011at144 line0011at160) (combine_check (x:=16) (y:=16) line0011at176 line0011at192)) (combine_check (x:=32) (y:=36) (combine_check (x:=16) (y:=16) line0011at208 line0011at224) (combine_check (x:=16) (y:=20) line0011at240 (combine_check (x:=16) (y:=4) line0011at256 line0011at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0011
