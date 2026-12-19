import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0602at0 : checked cache 6 0 2 0 16 = true := by decide +kernel
theorem line0602at16 : checked cache 6 0 2 16 16 = true := by decide +kernel
theorem line0602at32 : checked cache 6 0 2 32 16 = true := by decide +kernel
theorem line0602at48 : checked cache 6 0 2 48 16 = true := by decide +kernel
theorem line0602at64 : checked cache 6 0 2 64 16 = true := by decide +kernel
theorem line0602at80 : checked cache 6 0 2 80 16 = true := by decide +kernel
theorem line0602at96 : checked cache 6 0 2 96 16 = true := by decide +kernel
theorem line0602at112 : checked cache 6 0 2 112 16 = true := by decide +kernel
theorem line0602at128 : checked cache 6 0 2 128 16 = true := by decide +kernel
theorem line0602at144 : checked cache 6 0 2 144 16 = true := by decide +kernel
theorem line0602at160 : checked cache 6 0 2 160 16 = true := by decide +kernel
theorem line0602at176 : checked cache 6 0 2 176 16 = true := by decide +kernel
theorem line0602at192 : checked cache 6 0 2 192 16 = true := by decide +kernel
theorem line0602at208 : checked cache 6 0 2 208 16 = true := by decide +kernel
theorem line0602at224 : checked cache 6 0 2 224 16 = true := by decide +kernel
theorem line0602at240 : checked cache 6 0 2 240 16 = true := by decide +kernel
theorem line0602at256 : checked cache 6 0 2 256 16 = true := by decide +kernel
theorem line0602at272 : checked cache 6 0 2 272 16 = true := by decide +kernel
theorem line0602at288 : checked cache 6 0 2 288 12 = true := by decide +kernel

theorem safe0602 : Passed 6 0 2 :=
  pass_check (k:=300) (combine_check (x:=144) (y:=156) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0602at0 line0602at16) (combine_check (x:=16) (y:=16) line0602at32 line0602at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0602at64 line0602at80) (combine_check (x:=16) (y:=32) line0602at96 (combine_check (x:=16) (y:=16) line0602at112 line0602at128)))) (combine_check (x:=80) (y:=76) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0602at144 line0602at160) (combine_check (x:=16) (y:=32) line0602at176 (combine_check (x:=16) (y:=16) line0602at192 line0602at208))) (combine_check (x:=32) (y:=44) (combine_check (x:=16) (y:=16) line0602at224 line0602at240) (combine_check (x:=16) (y:=28) line0602at256 (combine_check (x:=16) (y:=12) line0602at272 line0602at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0602
