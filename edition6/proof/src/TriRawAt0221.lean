import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0221at0 : checked cache 2 2 1 0 16 = true := by decide +kernel
theorem line0221at16 : checked cache 2 2 1 16 16 = true := by decide +kernel
theorem line0221at32 : checked cache 2 2 1 32 16 = true := by decide +kernel
theorem line0221at48 : checked cache 2 2 1 48 16 = true := by decide +kernel
theorem line0221at64 : checked cache 2 2 1 64 16 = true := by decide +kernel
theorem line0221at80 : checked cache 2 2 1 80 16 = true := by decide +kernel
theorem line0221at96 : checked cache 2 2 1 96 16 = true := by decide +kernel
theorem line0221at112 : checked cache 2 2 1 112 16 = true := by decide +kernel
theorem line0221at128 : checked cache 2 2 1 128 16 = true := by decide +kernel
theorem line0221at144 : checked cache 2 2 1 144 16 = true := by decide +kernel
theorem line0221at160 : checked cache 2 2 1 160 16 = true := by decide +kernel
theorem line0221at176 : checked cache 2 2 1 176 16 = true := by decide +kernel
theorem line0221at192 : checked cache 2 2 1 192 16 = true := by decide +kernel
theorem line0221at208 : checked cache 2 2 1 208 16 = true := by decide +kernel
theorem line0221at224 : checked cache 2 2 1 224 16 = true := by decide +kernel
theorem line0221at240 : checked cache 2 2 1 240 16 = true := by decide +kernel
theorem line0221at256 : checked cache 2 2 1 256 16 = true := by decide +kernel
theorem line0221at272 : checked cache 2 2 1 272 12 = true := by decide +kernel

theorem safe0221 : Passed 2 2 1 :=
  pass_check (k:=284) (combine_check (x:=144) (y:=140) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0221at0 line0221at16) (combine_check (x:=16) (y:=16) line0221at32 line0221at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0221at64 line0221at80) (combine_check (x:=16) (y:=32) line0221at96 (combine_check (x:=16) (y:=16) line0221at112 line0221at128)))) (combine_check (x:=64) (y:=76) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0221at144 line0221at160) (combine_check (x:=16) (y:=16) line0221at176 line0221at192)) (combine_check (x:=32) (y:=44) (combine_check (x:=16) (y:=16) line0221at208 line0221at224) (combine_check (x:=16) (y:=28) line0221at240 (combine_check (x:=16) (y:=12) line0221at256 line0221at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0221
