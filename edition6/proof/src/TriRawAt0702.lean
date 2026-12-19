import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0702at0 : checked cache 7 0 2 0 16 = true := by decide +kernel
theorem line0702at16 : checked cache 7 0 2 16 16 = true := by decide +kernel
theorem line0702at32 : checked cache 7 0 2 32 16 = true := by decide +kernel
theorem line0702at48 : checked cache 7 0 2 48 16 = true := by decide +kernel
theorem line0702at64 : checked cache 7 0 2 64 16 = true := by decide +kernel
theorem line0702at80 : checked cache 7 0 2 80 16 = true := by decide +kernel
theorem line0702at96 : checked cache 7 0 2 96 16 = true := by decide +kernel
theorem line0702at112 : checked cache 7 0 2 112 16 = true := by decide +kernel
theorem line0702at128 : checked cache 7 0 2 128 16 = true := by decide +kernel
theorem line0702at144 : checked cache 7 0 2 144 16 = true := by decide +kernel
theorem line0702at160 : checked cache 7 0 2 160 16 = true := by decide +kernel
theorem line0702at176 : checked cache 7 0 2 176 16 = true := by decide +kernel
theorem line0702at192 : checked cache 7 0 2 192 16 = true := by decide +kernel
theorem line0702at208 : checked cache 7 0 2 208 16 = true := by decide +kernel
theorem line0702at224 : checked cache 7 0 2 224 16 = true := by decide +kernel
theorem line0702at240 : checked cache 7 0 2 240 16 = true := by decide +kernel
theorem line0702at256 : checked cache 7 0 2 256 16 = true := by decide +kernel
theorem line0702at272 : checked cache 7 0 2 272 16 = true := by decide +kernel
theorem line0702at288 : checked cache 7 0 2 288 16 = true := by decide +kernel

theorem safe0702 : Passed 7 0 2 :=
  pass_check (k:=304) (combine_check (x:=144) (y:=160) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0702at0 line0702at16) (combine_check (x:=16) (y:=16) line0702at32 line0702at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0702at64 line0702at80) (combine_check (x:=16) (y:=32) line0702at96 (combine_check (x:=16) (y:=16) line0702at112 line0702at128)))) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0702at144 line0702at160) (combine_check (x:=16) (y:=32) line0702at176 (combine_check (x:=16) (y:=16) line0702at192 line0702at208))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0702at224 line0702at240) (combine_check (x:=16) (y:=32) line0702at256 (combine_check (x:=16) (y:=16) line0702at272 line0702at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0702
