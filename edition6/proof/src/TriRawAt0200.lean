import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0200at0 : checked cache 2 0 0 0 16 = true := by decide +kernel
theorem line0200at16 : checked cache 2 0 0 16 16 = true := by decide +kernel
theorem line0200at32 : checked cache 2 0 0 32 16 = true := by decide +kernel
theorem line0200at48 : checked cache 2 0 0 48 16 = true := by decide +kernel
theorem line0200at64 : checked cache 2 0 0 64 16 = true := by decide +kernel
theorem line0200at80 : checked cache 2 0 0 80 16 = true := by decide +kernel
theorem line0200at96 : checked cache 2 0 0 96 16 = true := by decide +kernel
theorem line0200at112 : checked cache 2 0 0 112 16 = true := by decide +kernel
theorem line0200at128 : checked cache 2 0 0 128 16 = true := by decide +kernel
theorem line0200at144 : checked cache 2 0 0 144 16 = true := by decide +kernel
theorem line0200at160 : checked cache 2 0 0 160 16 = true := by decide +kernel
theorem line0200at176 : checked cache 2 0 0 176 16 = true := by decide +kernel
theorem line0200at192 : checked cache 2 0 0 192 16 = true := by decide +kernel
theorem line0200at208 : checked cache 2 0 0 208 16 = true := by decide +kernel
theorem line0200at224 : checked cache 2 0 0 224 16 = true := by decide +kernel
theorem line0200at240 : checked cache 2 0 0 240 16 = true := by decide +kernel
theorem line0200at256 : checked cache 2 0 0 256 16 = true := by decide +kernel
theorem line0200at272 : checked cache 2 0 0 272 12 = true := by decide +kernel

theorem safe0200 : Passed 2 0 0 :=
  pass_check (k:=284) (combine_check (x:=144) (y:=140) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0200at0 line0200at16) (combine_check (x:=16) (y:=16) line0200at32 line0200at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0200at64 line0200at80) (combine_check (x:=16) (y:=32) line0200at96 (combine_check (x:=16) (y:=16) line0200at112 line0200at128)))) (combine_check (x:=64) (y:=76) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0200at144 line0200at160) (combine_check (x:=16) (y:=16) line0200at176 line0200at192)) (combine_check (x:=32) (y:=44) (combine_check (x:=16) (y:=16) line0200at208 line0200at224) (combine_check (x:=16) (y:=28) line0200at240 (combine_check (x:=16) (y:=12) line0200at256 line0200at272))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0200
