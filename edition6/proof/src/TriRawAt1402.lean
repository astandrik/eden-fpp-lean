import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1402at0 : checked cache 14 0 2 0 16 = true := by decide +kernel
theorem line1402at16 : checked cache 14 0 2 16 16 = true := by decide +kernel
theorem line1402at32 : checked cache 14 0 2 32 16 = true := by decide +kernel
theorem line1402at48 : checked cache 14 0 2 48 16 = true := by decide +kernel
theorem line1402at64 : checked cache 14 0 2 64 16 = true := by decide +kernel
theorem line1402at80 : checked cache 14 0 2 80 16 = true := by decide +kernel
theorem line1402at96 : checked cache 14 0 2 96 16 = true := by decide +kernel
theorem line1402at112 : checked cache 14 0 2 112 16 = true := by decide +kernel
theorem line1402at128 : checked cache 14 0 2 128 16 = true := by decide +kernel
theorem line1402at144 : checked cache 14 0 2 144 16 = true := by decide +kernel
theorem line1402at160 : checked cache 14 0 2 160 16 = true := by decide +kernel
theorem line1402at176 : checked cache 14 0 2 176 16 = true := by decide +kernel
theorem line1402at192 : checked cache 14 0 2 192 16 = true := by decide +kernel
theorem line1402at208 : checked cache 14 0 2 208 16 = true := by decide +kernel
theorem line1402at224 : checked cache 14 0 2 224 16 = true := by decide +kernel
theorem line1402at240 : checked cache 14 0 2 240 16 = true := by decide +kernel
theorem line1402at256 : checked cache 14 0 2 256 16 = true := by decide +kernel
theorem line1402at272 : checked cache 14 0 2 272 16 = true := by decide +kernel
theorem line1402at288 : checked cache 14 0 2 288 16 = true := by decide +kernel
theorem line1402at304 : checked cache 14 0 2 304 16 = true := by decide +kernel
theorem line1402at320 : checked cache 14 0 2 320 12 = true := by decide +kernel

theorem safe1402 : Passed 14 0 2 :=
  pass_check (k:=332) (combine_check (x:=160) (y:=172) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1402at0 line1402at16) (combine_check (x:=16) (y:=32) line1402at32 (combine_check (x:=16) (y:=16) line1402at48 line1402at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1402at80 line1402at96) (combine_check (x:=16) (y:=32) line1402at112 (combine_check (x:=16) (y:=16) line1402at128 line1402at144)))) (combine_check (x:=80) (y:=92) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1402at160 line1402at176) (combine_check (x:=16) (y:=32) line1402at192 (combine_check (x:=16) (y:=16) line1402at208 line1402at224))) (combine_check (x:=48) (y:=44) (combine_check (x:=16) (y:=32) line1402at240 (combine_check (x:=16) (y:=16) line1402at256 line1402at272)) (combine_check (x:=16) (y:=28) line1402at288 (combine_check (x:=16) (y:=12) line1402at304 line1402at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1402
