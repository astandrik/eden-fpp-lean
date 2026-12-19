import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0311at0 : checked cache 3 1 1 0 16 = true := by decide +kernel
theorem line0311at16 : checked cache 3 1 1 16 16 = true := by decide +kernel
theorem line0311at32 : checked cache 3 1 1 32 16 = true := by decide +kernel
theorem line0311at48 : checked cache 3 1 1 48 16 = true := by decide +kernel
theorem line0311at64 : checked cache 3 1 1 64 16 = true := by decide +kernel
theorem line0311at80 : checked cache 3 1 1 80 16 = true := by decide +kernel
theorem line0311at96 : checked cache 3 1 1 96 16 = true := by decide +kernel
theorem line0311at112 : checked cache 3 1 1 112 16 = true := by decide +kernel
theorem line0311at128 : checked cache 3 1 1 128 16 = true := by decide +kernel
theorem line0311at144 : checked cache 3 1 1 144 16 = true := by decide +kernel
theorem line0311at160 : checked cache 3 1 1 160 16 = true := by decide +kernel
theorem line0311at176 : checked cache 3 1 1 176 16 = true := by decide +kernel
theorem line0311at192 : checked cache 3 1 1 192 16 = true := by decide +kernel
theorem line0311at208 : checked cache 3 1 1 208 16 = true := by decide +kernel
theorem line0311at224 : checked cache 3 1 1 224 16 = true := by decide +kernel
theorem line0311at240 : checked cache 3 1 1 240 16 = true := by decide +kernel
theorem line0311at256 : checked cache 3 1 1 256 16 = true := by decide +kernel
theorem line0311at272 : checked cache 3 1 1 272 16 = true := by decide +kernel

theorem safe0311 : Passed 3 1 1 :=
  pass_check (k:=288) (combine_check (x:=144) (y:=144) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0311at0 line0311at16) (combine_check (x:=16) (y:=16) line0311at32 line0311at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0311at64 line0311at80) (combine_check (x:=16) (y:=32) line0311at96 (combine_check (x:=16) (y:=16) line0311at112 line0311at128)))) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0311at144 line0311at160) (combine_check (x:=16) (y:=16) line0311at176 line0311at192)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0311at208 line0311at224) (combine_check (x:=16) (y:=32) line0311at240 (combine_check (x:=16) (y:=16) line0311at256 line0311at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0311
