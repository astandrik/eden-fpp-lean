import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0612at0 : checked cache 6 1 2 0 16 = true := by decide +kernel
theorem line0612at16 : checked cache 6 1 2 16 16 = true := by decide +kernel
theorem line0612at32 : checked cache 6 1 2 32 16 = true := by decide +kernel
theorem line0612at48 : checked cache 6 1 2 48 16 = true := by decide +kernel
theorem line0612at64 : checked cache 6 1 2 64 16 = true := by decide +kernel
theorem line0612at80 : checked cache 6 1 2 80 16 = true := by decide +kernel
theorem line0612at96 : checked cache 6 1 2 96 16 = true := by decide +kernel
theorem line0612at112 : checked cache 6 1 2 112 16 = true := by decide +kernel
theorem line0612at128 : checked cache 6 1 2 128 16 = true := by decide +kernel
theorem line0612at144 : checked cache 6 1 2 144 16 = true := by decide +kernel
theorem line0612at160 : checked cache 6 1 2 160 16 = true := by decide +kernel
theorem line0612at176 : checked cache 6 1 2 176 16 = true := by decide +kernel
theorem line0612at192 : checked cache 6 1 2 192 16 = true := by decide +kernel
theorem line0612at208 : checked cache 6 1 2 208 16 = true := by decide +kernel
theorem line0612at224 : checked cache 6 1 2 224 16 = true := by decide +kernel
theorem line0612at240 : checked cache 6 1 2 240 16 = true := by decide +kernel
theorem line0612at256 : checked cache 6 1 2 256 16 = true := by decide +kernel
theorem line0612at272 : checked cache 6 1 2 272 16 = true := by decide +kernel
theorem line0612at288 : checked cache 6 1 2 288 12 = true := by decide +kernel

theorem safe0612 : Passed 6 1 2 :=
  pass_check (k:=300) (combine_check (x:=144) (y:=156) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0612at0 line0612at16) (combine_check (x:=16) (y:=16) line0612at32 line0612at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0612at64 line0612at80) (combine_check (x:=16) (y:=32) line0612at96 (combine_check (x:=16) (y:=16) line0612at112 line0612at128)))) (combine_check (x:=80) (y:=76) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0612at144 line0612at160) (combine_check (x:=16) (y:=32) line0612at176 (combine_check (x:=16) (y:=16) line0612at192 line0612at208))) (combine_check (x:=32) (y:=44) (combine_check (x:=16) (y:=16) line0612at224 line0612at240) (combine_check (x:=16) (y:=28) line0612at256 (combine_check (x:=16) (y:=12) line0612at272 line0612at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0612
