import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0700at0 : checked cache 7 0 0 0 16 = true := by decide +kernel
theorem line0700at16 : checked cache 7 0 0 16 16 = true := by decide +kernel
theorem line0700at32 : checked cache 7 0 0 32 16 = true := by decide +kernel
theorem line0700at48 : checked cache 7 0 0 48 16 = true := by decide +kernel
theorem line0700at64 : checked cache 7 0 0 64 16 = true := by decide +kernel
theorem line0700at80 : checked cache 7 0 0 80 16 = true := by decide +kernel
theorem line0700at96 : checked cache 7 0 0 96 16 = true := by decide +kernel
theorem line0700at112 : checked cache 7 0 0 112 16 = true := by decide +kernel
theorem line0700at128 : checked cache 7 0 0 128 16 = true := by decide +kernel
theorem line0700at144 : checked cache 7 0 0 144 16 = true := by decide +kernel
theorem line0700at160 : checked cache 7 0 0 160 16 = true := by decide +kernel
theorem line0700at176 : checked cache 7 0 0 176 16 = true := by decide +kernel
theorem line0700at192 : checked cache 7 0 0 192 16 = true := by decide +kernel
theorem line0700at208 : checked cache 7 0 0 208 16 = true := by decide +kernel
theorem line0700at224 : checked cache 7 0 0 224 16 = true := by decide +kernel
theorem line0700at240 : checked cache 7 0 0 240 16 = true := by decide +kernel
theorem line0700at256 : checked cache 7 0 0 256 16 = true := by decide +kernel
theorem line0700at272 : checked cache 7 0 0 272 16 = true := by decide +kernel
theorem line0700at288 : checked cache 7 0 0 288 16 = true := by decide +kernel

theorem safe0700 : Passed 7 0 0 :=
  pass_check (k:=304) (combine_check (x:=144) (y:=160) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0700at0 line0700at16) (combine_check (x:=16) (y:=16) line0700at32 line0700at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0700at64 line0700at80) (combine_check (x:=16) (y:=32) line0700at96 (combine_check (x:=16) (y:=16) line0700at112 line0700at128)))) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0700at144 line0700at160) (combine_check (x:=16) (y:=32) line0700at176 (combine_check (x:=16) (y:=16) line0700at192 line0700at208))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0700at224 line0700at240) (combine_check (x:=16) (y:=32) line0700at256 (combine_check (x:=16) (y:=16) line0700at272 line0700at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0700
