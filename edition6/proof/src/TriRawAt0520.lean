import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0520at0 : checked cache 5 2 0 0 16 = true := by decide +kernel
theorem line0520at16 : checked cache 5 2 0 16 16 = true := by decide +kernel
theorem line0520at32 : checked cache 5 2 0 32 16 = true := by decide +kernel
theorem line0520at48 : checked cache 5 2 0 48 16 = true := by decide +kernel
theorem line0520at64 : checked cache 5 2 0 64 16 = true := by decide +kernel
theorem line0520at80 : checked cache 5 2 0 80 16 = true := by decide +kernel
theorem line0520at96 : checked cache 5 2 0 96 16 = true := by decide +kernel
theorem line0520at112 : checked cache 5 2 0 112 16 = true := by decide +kernel
theorem line0520at128 : checked cache 5 2 0 128 16 = true := by decide +kernel
theorem line0520at144 : checked cache 5 2 0 144 16 = true := by decide +kernel
theorem line0520at160 : checked cache 5 2 0 160 16 = true := by decide +kernel
theorem line0520at176 : checked cache 5 2 0 176 16 = true := by decide +kernel
theorem line0520at192 : checked cache 5 2 0 192 16 = true := by decide +kernel
theorem line0520at208 : checked cache 5 2 0 208 16 = true := by decide +kernel
theorem line0520at224 : checked cache 5 2 0 224 16 = true := by decide +kernel
theorem line0520at240 : checked cache 5 2 0 240 16 = true := by decide +kernel
theorem line0520at256 : checked cache 5 2 0 256 16 = true := by decide +kernel
theorem line0520at272 : checked cache 5 2 0 272 16 = true := by decide +kernel
theorem line0520at288 : checked cache 5 2 0 288 8 = true := by decide +kernel

theorem safe0520 : Passed 5 2 0 :=
  pass_check (k:=296) (combine_check (x:=144) (y:=152) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0520at0 line0520at16) (combine_check (x:=16) (y:=16) line0520at32 line0520at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0520at64 line0520at80) (combine_check (x:=16) (y:=32) line0520at96 (combine_check (x:=16) (y:=16) line0520at112 line0520at128)))) (combine_check (x:=80) (y:=72) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0520at144 line0520at160) (combine_check (x:=16) (y:=32) line0520at176 (combine_check (x:=16) (y:=16) line0520at192 line0520at208))) (combine_check (x:=32) (y:=40) (combine_check (x:=16) (y:=16) line0520at224 line0520at240) (combine_check (x:=16) (y:=24) line0520at256 (combine_check (x:=16) (y:=8) line0520at272 line0520at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0520
