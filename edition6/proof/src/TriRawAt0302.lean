import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0302at0 : checked cache 3 0 2 0 16 = true := by decide +kernel
theorem line0302at16 : checked cache 3 0 2 16 16 = true := by decide +kernel
theorem line0302at32 : checked cache 3 0 2 32 16 = true := by decide +kernel
theorem line0302at48 : checked cache 3 0 2 48 16 = true := by decide +kernel
theorem line0302at64 : checked cache 3 0 2 64 16 = true := by decide +kernel
theorem line0302at80 : checked cache 3 0 2 80 16 = true := by decide +kernel
theorem line0302at96 : checked cache 3 0 2 96 16 = true := by decide +kernel
theorem line0302at112 : checked cache 3 0 2 112 16 = true := by decide +kernel
theorem line0302at128 : checked cache 3 0 2 128 16 = true := by decide +kernel
theorem line0302at144 : checked cache 3 0 2 144 16 = true := by decide +kernel
theorem line0302at160 : checked cache 3 0 2 160 16 = true := by decide +kernel
theorem line0302at176 : checked cache 3 0 2 176 16 = true := by decide +kernel
theorem line0302at192 : checked cache 3 0 2 192 16 = true := by decide +kernel
theorem line0302at208 : checked cache 3 0 2 208 16 = true := by decide +kernel
theorem line0302at224 : checked cache 3 0 2 224 16 = true := by decide +kernel
theorem line0302at240 : checked cache 3 0 2 240 16 = true := by decide +kernel
theorem line0302at256 : checked cache 3 0 2 256 16 = true := by decide +kernel
theorem line0302at272 : checked cache 3 0 2 272 16 = true := by decide +kernel

theorem safe0302 : Passed 3 0 2 :=
  pass_check (k:=288) (combine_check (x:=144) (y:=144) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0302at0 line0302at16) (combine_check (x:=16) (y:=16) line0302at32 line0302at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0302at64 line0302at80) (combine_check (x:=16) (y:=32) line0302at96 (combine_check (x:=16) (y:=16) line0302at112 line0302at128)))) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0302at144 line0302at160) (combine_check (x:=16) (y:=16) line0302at176 line0302at192)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0302at208 line0302at224) (combine_check (x:=16) (y:=32) line0302at240 (combine_check (x:=16) (y:=16) line0302at256 line0302at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0302
