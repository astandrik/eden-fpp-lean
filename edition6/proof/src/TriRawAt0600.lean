import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0600at0 : checked cache 6 0 0 0 16 = true := by decide +kernel
theorem line0600at16 : checked cache 6 0 0 16 16 = true := by decide +kernel
theorem line0600at32 : checked cache 6 0 0 32 16 = true := by decide +kernel
theorem line0600at48 : checked cache 6 0 0 48 16 = true := by decide +kernel
theorem line0600at64 : checked cache 6 0 0 64 16 = true := by decide +kernel
theorem line0600at80 : checked cache 6 0 0 80 16 = true := by decide +kernel
theorem line0600at96 : checked cache 6 0 0 96 16 = true := by decide +kernel
theorem line0600at112 : checked cache 6 0 0 112 16 = true := by decide +kernel
theorem line0600at128 : checked cache 6 0 0 128 16 = true := by decide +kernel
theorem line0600at144 : checked cache 6 0 0 144 16 = true := by decide +kernel
theorem line0600at160 : checked cache 6 0 0 160 16 = true := by decide +kernel
theorem line0600at176 : checked cache 6 0 0 176 16 = true := by decide +kernel
theorem line0600at192 : checked cache 6 0 0 192 16 = true := by decide +kernel
theorem line0600at208 : checked cache 6 0 0 208 16 = true := by decide +kernel
theorem line0600at224 : checked cache 6 0 0 224 16 = true := by decide +kernel
theorem line0600at240 : checked cache 6 0 0 240 16 = true := by decide +kernel
theorem line0600at256 : checked cache 6 0 0 256 16 = true := by decide +kernel
theorem line0600at272 : checked cache 6 0 0 272 16 = true := by decide +kernel
theorem line0600at288 : checked cache 6 0 0 288 12 = true := by decide +kernel

theorem safe0600 : Passed 6 0 0 :=
  pass_check (k:=300) (combine_check (x:=144) (y:=156) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0600at0 line0600at16) (combine_check (x:=16) (y:=16) line0600at32 line0600at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0600at64 line0600at80) (combine_check (x:=16) (y:=32) line0600at96 (combine_check (x:=16) (y:=16) line0600at112 line0600at128)))) (combine_check (x:=80) (y:=76) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0600at144 line0600at160) (combine_check (x:=16) (y:=32) line0600at176 (combine_check (x:=16) (y:=16) line0600at192 line0600at208))) (combine_check (x:=32) (y:=44) (combine_check (x:=16) (y:=16) line0600at224 line0600at240) (combine_check (x:=16) (y:=28) line0600at256 (combine_check (x:=16) (y:=12) line0600at272 line0600at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0600
