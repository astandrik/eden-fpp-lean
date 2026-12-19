import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1420at0 : checked cache 14 2 0 0 16 = true := by decide +kernel
theorem line1420at16 : checked cache 14 2 0 16 16 = true := by decide +kernel
theorem line1420at32 : checked cache 14 2 0 32 16 = true := by decide +kernel
theorem line1420at48 : checked cache 14 2 0 48 16 = true := by decide +kernel
theorem line1420at64 : checked cache 14 2 0 64 16 = true := by decide +kernel
theorem line1420at80 : checked cache 14 2 0 80 16 = true := by decide +kernel
theorem line1420at96 : checked cache 14 2 0 96 16 = true := by decide +kernel
theorem line1420at112 : checked cache 14 2 0 112 16 = true := by decide +kernel
theorem line1420at128 : checked cache 14 2 0 128 16 = true := by decide +kernel
theorem line1420at144 : checked cache 14 2 0 144 16 = true := by decide +kernel
theorem line1420at160 : checked cache 14 2 0 160 16 = true := by decide +kernel
theorem line1420at176 : checked cache 14 2 0 176 16 = true := by decide +kernel
theorem line1420at192 : checked cache 14 2 0 192 16 = true := by decide +kernel
theorem line1420at208 : checked cache 14 2 0 208 16 = true := by decide +kernel
theorem line1420at224 : checked cache 14 2 0 224 16 = true := by decide +kernel
theorem line1420at240 : checked cache 14 2 0 240 16 = true := by decide +kernel
theorem line1420at256 : checked cache 14 2 0 256 16 = true := by decide +kernel
theorem line1420at272 : checked cache 14 2 0 272 16 = true := by decide +kernel
theorem line1420at288 : checked cache 14 2 0 288 16 = true := by decide +kernel
theorem line1420at304 : checked cache 14 2 0 304 16 = true := by decide +kernel
theorem line1420at320 : checked cache 14 2 0 320 12 = true := by decide +kernel

theorem safe1420 : Passed 14 2 0 :=
  pass_check (k:=332) (combine_check (x:=160) (y:=172) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1420at0 line1420at16) (combine_check (x:=16) (y:=32) line1420at32 (combine_check (x:=16) (y:=16) line1420at48 line1420at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1420at80 line1420at96) (combine_check (x:=16) (y:=32) line1420at112 (combine_check (x:=16) (y:=16) line1420at128 line1420at144)))) (combine_check (x:=80) (y:=92) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1420at160 line1420at176) (combine_check (x:=16) (y:=32) line1420at192 (combine_check (x:=16) (y:=16) line1420at208 line1420at224))) (combine_check (x:=48) (y:=44) (combine_check (x:=16) (y:=32) line1420at240 (combine_check (x:=16) (y:=16) line1420at256 line1420at272)) (combine_check (x:=16) (y:=28) line1420at288 (combine_check (x:=16) (y:=12) line1420at304 line1420at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1420
