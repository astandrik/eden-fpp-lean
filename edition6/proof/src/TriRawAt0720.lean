import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0720at0 : checked cache 7 2 0 0 16 = true := by decide +kernel
theorem line0720at16 : checked cache 7 2 0 16 16 = true := by decide +kernel
theorem line0720at32 : checked cache 7 2 0 32 16 = true := by decide +kernel
theorem line0720at48 : checked cache 7 2 0 48 16 = true := by decide +kernel
theorem line0720at64 : checked cache 7 2 0 64 16 = true := by decide +kernel
theorem line0720at80 : checked cache 7 2 0 80 16 = true := by decide +kernel
theorem line0720at96 : checked cache 7 2 0 96 16 = true := by decide +kernel
theorem line0720at112 : checked cache 7 2 0 112 16 = true := by decide +kernel
theorem line0720at128 : checked cache 7 2 0 128 16 = true := by decide +kernel
theorem line0720at144 : checked cache 7 2 0 144 16 = true := by decide +kernel
theorem line0720at160 : checked cache 7 2 0 160 16 = true := by decide +kernel
theorem line0720at176 : checked cache 7 2 0 176 16 = true := by decide +kernel
theorem line0720at192 : checked cache 7 2 0 192 16 = true := by decide +kernel
theorem line0720at208 : checked cache 7 2 0 208 16 = true := by decide +kernel
theorem line0720at224 : checked cache 7 2 0 224 16 = true := by decide +kernel
theorem line0720at240 : checked cache 7 2 0 240 16 = true := by decide +kernel
theorem line0720at256 : checked cache 7 2 0 256 16 = true := by decide +kernel
theorem line0720at272 : checked cache 7 2 0 272 16 = true := by decide +kernel
theorem line0720at288 : checked cache 7 2 0 288 16 = true := by decide +kernel

theorem safe0720 : Passed 7 2 0 :=
  pass_check (k:=304) (combine_check (x:=144) (y:=160) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0720at0 line0720at16) (combine_check (x:=16) (y:=16) line0720at32 line0720at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0720at64 line0720at80) (combine_check (x:=16) (y:=32) line0720at96 (combine_check (x:=16) (y:=16) line0720at112 line0720at128)))) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0720at144 line0720at160) (combine_check (x:=16) (y:=32) line0720at176 (combine_check (x:=16) (y:=16) line0720at192 line0720at208))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0720at224 line0720at240) (combine_check (x:=16) (y:=32) line0720at256 (combine_check (x:=16) (y:=16) line0720at272 line0720at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0720
