import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0722at0 : checked cache 7 2 2 0 16 = true := by decide +kernel
theorem line0722at16 : checked cache 7 2 2 16 16 = true := by decide +kernel
theorem line0722at32 : checked cache 7 2 2 32 16 = true := by decide +kernel
theorem line0722at48 : checked cache 7 2 2 48 16 = true := by decide +kernel
theorem line0722at64 : checked cache 7 2 2 64 16 = true := by decide +kernel
theorem line0722at80 : checked cache 7 2 2 80 16 = true := by decide +kernel
theorem line0722at96 : checked cache 7 2 2 96 16 = true := by decide +kernel
theorem line0722at112 : checked cache 7 2 2 112 16 = true := by decide +kernel
theorem line0722at128 : checked cache 7 2 2 128 16 = true := by decide +kernel
theorem line0722at144 : checked cache 7 2 2 144 16 = true := by decide +kernel
theorem line0722at160 : checked cache 7 2 2 160 16 = true := by decide +kernel
theorem line0722at176 : checked cache 7 2 2 176 16 = true := by decide +kernel
theorem line0722at192 : checked cache 7 2 2 192 16 = true := by decide +kernel
theorem line0722at208 : checked cache 7 2 2 208 16 = true := by decide +kernel
theorem line0722at224 : checked cache 7 2 2 224 16 = true := by decide +kernel
theorem line0722at240 : checked cache 7 2 2 240 16 = true := by decide +kernel
theorem line0722at256 : checked cache 7 2 2 256 16 = true := by decide +kernel
theorem line0722at272 : checked cache 7 2 2 272 16 = true := by decide +kernel
theorem line0722at288 : checked cache 7 2 2 288 16 = true := by decide +kernel

theorem safe0722 : Passed 7 2 2 :=
  pass_check (k:=304) (combine_check (x:=144) (y:=160) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0722at0 line0722at16) (combine_check (x:=16) (y:=16) line0722at32 line0722at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0722at64 line0722at80) (combine_check (x:=16) (y:=32) line0722at96 (combine_check (x:=16) (y:=16) line0722at112 line0722at128)))) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0722at144 line0722at160) (combine_check (x:=16) (y:=32) line0722at176 (combine_check (x:=16) (y:=16) line0722at192 line0722at208))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0722at224 line0722at240) (combine_check (x:=16) (y:=32) line0722at256 (combine_check (x:=16) (y:=16) line0722at272 line0722at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0722
