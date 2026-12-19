import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0202at0 : checked cache 2 0 2 0 16 = true := by decide +kernel
theorem line0202at16 : checked cache 2 0 2 16 16 = true := by decide +kernel
theorem line0202at32 : checked cache 2 0 2 32 16 = true := by decide +kernel
theorem line0202at48 : checked cache 2 0 2 48 16 = true := by decide +kernel
theorem line0202at64 : checked cache 2 0 2 64 16 = true := by decide +kernel
theorem line0202at80 : checked cache 2 0 2 80 16 = true := by decide +kernel
theorem line0202at96 : checked cache 2 0 2 96 16 = true := by decide +kernel
theorem line0202at112 : checked cache 2 0 2 112 16 = true := by decide +kernel
theorem line0202at128 : checked cache 2 0 2 128 16 = true := by decide +kernel
theorem line0202at144 : checked cache 2 0 2 144 16 = true := by decide +kernel
theorem line0202at160 : checked cache 2 0 2 160 16 = true := by decide +kernel
theorem line0202at176 : checked cache 2 0 2 176 16 = true := by decide +kernel
theorem line0202at192 : checked cache 2 0 2 192 16 = true := by decide +kernel
theorem line0202at208 : checked cache 2 0 2 208 16 = true := by decide +kernel
theorem line0202at224 : checked cache 2 0 2 224 16 = true := by decide +kernel
theorem line0202at240 : checked cache 2 0 2 240 16 = true := by decide +kernel
theorem line0202at256 : checked cache 2 0 2 256 16 = true := by decide +kernel
theorem line0202at272 : checked cache 2 0 2 272 12 = true := by decide +kernel

theorem safe0202 : Passed 2 0 2 :=
  pass_check (k:=284) (combine_check (x:=144) (y:=140) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0202at0 line0202at16) (combine_check (x:=16) (y:=16) line0202at32 line0202at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0202at64 line0202at80) (combine_check (x:=16) (y:=32) line0202at96 (combine_check (x:=16) (y:=16) line0202at112 line0202at128)))) (combine_check (x:=64) (y:=76) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0202at144 line0202at160) (combine_check (x:=16) (y:=16) line0202at176 line0202at192)) (combine_check (x:=32) (y:=44) (combine_check (x:=16) (y:=16) line0202at208 line0202at224) (combine_check (x:=16) (y:=28) line0202at240 (combine_check (x:=16) (y:=12) line0202at256 line0202at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0202
