import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0222at0 : checked cache 2 2 2 0 16 = true := by decide +kernel
theorem line0222at16 : checked cache 2 2 2 16 16 = true := by decide +kernel
theorem line0222at32 : checked cache 2 2 2 32 16 = true := by decide +kernel
theorem line0222at48 : checked cache 2 2 2 48 16 = true := by decide +kernel
theorem line0222at64 : checked cache 2 2 2 64 16 = true := by decide +kernel
theorem line0222at80 : checked cache 2 2 2 80 16 = true := by decide +kernel
theorem line0222at96 : checked cache 2 2 2 96 16 = true := by decide +kernel
theorem line0222at112 : checked cache 2 2 2 112 16 = true := by decide +kernel
theorem line0222at128 : checked cache 2 2 2 128 16 = true := by decide +kernel
theorem line0222at144 : checked cache 2 2 2 144 16 = true := by decide +kernel
theorem line0222at160 : checked cache 2 2 2 160 16 = true := by decide +kernel
theorem line0222at176 : checked cache 2 2 2 176 16 = true := by decide +kernel
theorem line0222at192 : checked cache 2 2 2 192 16 = true := by decide +kernel
theorem line0222at208 : checked cache 2 2 2 208 16 = true := by decide +kernel
theorem line0222at224 : checked cache 2 2 2 224 16 = true := by decide +kernel
theorem line0222at240 : checked cache 2 2 2 240 16 = true := by decide +kernel
theorem line0222at256 : checked cache 2 2 2 256 16 = true := by decide +kernel
theorem line0222at272 : checked cache 2 2 2 272 12 = true := by decide +kernel

theorem safe0222 : Passed 2 2 2 :=
  pass_check (k:=284) (combine_check (x:=144) (y:=140) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0222at0 line0222at16) (combine_check (x:=16) (y:=16) line0222at32 line0222at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0222at64 line0222at80) (combine_check (x:=16) (y:=32) line0222at96 (combine_check (x:=16) (y:=16) line0222at112 line0222at128)))) (combine_check (x:=64) (y:=76) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0222at144 line0222at160) (combine_check (x:=16) (y:=16) line0222at176 line0222at192)) (combine_check (x:=32) (y:=44) (combine_check (x:=16) (y:=16) line0222at208 line0222at224) (combine_check (x:=16) (y:=28) line0222at240 (combine_check (x:=16) (y:=12) line0222at256 line0222at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0222
