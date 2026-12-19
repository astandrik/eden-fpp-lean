import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0611at0 : checked cache 6 1 1 0 16 = true := by decide +kernel
theorem line0611at16 : checked cache 6 1 1 16 16 = true := by decide +kernel
theorem line0611at32 : checked cache 6 1 1 32 16 = true := by decide +kernel
theorem line0611at48 : checked cache 6 1 1 48 16 = true := by decide +kernel
theorem line0611at64 : checked cache 6 1 1 64 16 = true := by decide +kernel
theorem line0611at80 : checked cache 6 1 1 80 16 = true := by decide +kernel
theorem line0611at96 : checked cache 6 1 1 96 16 = true := by decide +kernel
theorem line0611at112 : checked cache 6 1 1 112 16 = true := by decide +kernel
theorem line0611at128 : checked cache 6 1 1 128 16 = true := by decide +kernel
theorem line0611at144 : checked cache 6 1 1 144 16 = true := by decide +kernel
theorem line0611at160 : checked cache 6 1 1 160 16 = true := by decide +kernel
theorem line0611at176 : checked cache 6 1 1 176 16 = true := by decide +kernel
theorem line0611at192 : checked cache 6 1 1 192 16 = true := by decide +kernel
theorem line0611at208 : checked cache 6 1 1 208 16 = true := by decide +kernel
theorem line0611at224 : checked cache 6 1 1 224 16 = true := by decide +kernel
theorem line0611at240 : checked cache 6 1 1 240 16 = true := by decide +kernel
theorem line0611at256 : checked cache 6 1 1 256 16 = true := by decide +kernel
theorem line0611at272 : checked cache 6 1 1 272 16 = true := by decide +kernel
theorem line0611at288 : checked cache 6 1 1 288 12 = true := by decide +kernel

theorem safe0611 : Passed 6 1 1 :=
  pass_check (k:=300) (combine_check (x:=144) (y:=156) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0611at0 line0611at16) (combine_check (x:=16) (y:=16) line0611at32 line0611at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0611at64 line0611at80) (combine_check (x:=16) (y:=32) line0611at96 (combine_check (x:=16) (y:=16) line0611at112 line0611at128)))) (combine_check (x:=80) (y:=76) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0611at144 line0611at160) (combine_check (x:=16) (y:=32) line0611at176 (combine_check (x:=16) (y:=16) line0611at192 line0611at208))) (combine_check (x:=32) (y:=44) (combine_check (x:=16) (y:=16) line0611at224 line0611at240) (combine_check (x:=16) (y:=28) line0611at256 (combine_check (x:=16) (y:=12) line0611at272 line0611at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0611
