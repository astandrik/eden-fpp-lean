import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0301at0 : checked cache 3 0 1 0 16 = true := by decide +kernel
theorem line0301at16 : checked cache 3 0 1 16 16 = true := by decide +kernel
theorem line0301at32 : checked cache 3 0 1 32 16 = true := by decide +kernel
theorem line0301at48 : checked cache 3 0 1 48 16 = true := by decide +kernel
theorem line0301at64 : checked cache 3 0 1 64 16 = true := by decide +kernel
theorem line0301at80 : checked cache 3 0 1 80 16 = true := by decide +kernel
theorem line0301at96 : checked cache 3 0 1 96 16 = true := by decide +kernel
theorem line0301at112 : checked cache 3 0 1 112 16 = true := by decide +kernel
theorem line0301at128 : checked cache 3 0 1 128 16 = true := by decide +kernel
theorem line0301at144 : checked cache 3 0 1 144 16 = true := by decide +kernel
theorem line0301at160 : checked cache 3 0 1 160 16 = true := by decide +kernel
theorem line0301at176 : checked cache 3 0 1 176 16 = true := by decide +kernel
theorem line0301at192 : checked cache 3 0 1 192 16 = true := by decide +kernel
theorem line0301at208 : checked cache 3 0 1 208 16 = true := by decide +kernel
theorem line0301at224 : checked cache 3 0 1 224 16 = true := by decide +kernel
theorem line0301at240 : checked cache 3 0 1 240 16 = true := by decide +kernel
theorem line0301at256 : checked cache 3 0 1 256 16 = true := by decide +kernel
theorem line0301at272 : checked cache 3 0 1 272 16 = true := by decide +kernel

theorem safe0301 : Passed 3 0 1 :=
  pass_check (k:=288) (combine_check (x:=144) (y:=144) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0301at0 line0301at16) (combine_check (x:=16) (y:=16) line0301at32 line0301at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0301at64 line0301at80) (combine_check (x:=16) (y:=32) line0301at96 (combine_check (x:=16) (y:=16) line0301at112 line0301at128)))) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0301at144 line0301at160) (combine_check (x:=16) (y:=16) line0301at176 line0301at192)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0301at208 line0301at224) (combine_check (x:=16) (y:=32) line0301at240 (combine_check (x:=16) (y:=16) line0301at256 line0301at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0301
