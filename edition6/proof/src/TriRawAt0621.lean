import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0621at0 : checked cache 6 2 1 0 16 = true := by decide +kernel
theorem line0621at16 : checked cache 6 2 1 16 16 = true := by decide +kernel
theorem line0621at32 : checked cache 6 2 1 32 16 = true := by decide +kernel
theorem line0621at48 : checked cache 6 2 1 48 16 = true := by decide +kernel
theorem line0621at64 : checked cache 6 2 1 64 16 = true := by decide +kernel
theorem line0621at80 : checked cache 6 2 1 80 16 = true := by decide +kernel
theorem line0621at96 : checked cache 6 2 1 96 16 = true := by decide +kernel
theorem line0621at112 : checked cache 6 2 1 112 16 = true := by decide +kernel
theorem line0621at128 : checked cache 6 2 1 128 16 = true := by decide +kernel
theorem line0621at144 : checked cache 6 2 1 144 16 = true := by decide +kernel
theorem line0621at160 : checked cache 6 2 1 160 16 = true := by decide +kernel
theorem line0621at176 : checked cache 6 2 1 176 16 = true := by decide +kernel
theorem line0621at192 : checked cache 6 2 1 192 16 = true := by decide +kernel
theorem line0621at208 : checked cache 6 2 1 208 16 = true := by decide +kernel
theorem line0621at224 : checked cache 6 2 1 224 16 = true := by decide +kernel
theorem line0621at240 : checked cache 6 2 1 240 16 = true := by decide +kernel
theorem line0621at256 : checked cache 6 2 1 256 16 = true := by decide +kernel
theorem line0621at272 : checked cache 6 2 1 272 16 = true := by decide +kernel
theorem line0621at288 : checked cache 6 2 1 288 12 = true := by decide +kernel

theorem safe0621 : Passed 6 2 1 :=
  pass_check (k:=300) (combine_check (x:=144) (y:=156) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0621at0 line0621at16) (combine_check (x:=16) (y:=16) line0621at32 line0621at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0621at64 line0621at80) (combine_check (x:=16) (y:=32) line0621at96 (combine_check (x:=16) (y:=16) line0621at112 line0621at128)))) (combine_check (x:=80) (y:=76) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0621at144 line0621at160) (combine_check (x:=16) (y:=32) line0621at176 (combine_check (x:=16) (y:=16) line0621at192 line0621at208))) (combine_check (x:=32) (y:=44) (combine_check (x:=16) (y:=16) line0621at224 line0621at240) (combine_check (x:=16) (y:=28) line0621at256 (combine_check (x:=16) (y:=12) line0621at272 line0621at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0621
