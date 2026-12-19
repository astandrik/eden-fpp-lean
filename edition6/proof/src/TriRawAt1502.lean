import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1502at0 : checked cache 15 0 2 0 16 = true := by decide +kernel
theorem line1502at16 : checked cache 15 0 2 16 16 = true := by decide +kernel
theorem line1502at32 : checked cache 15 0 2 32 16 = true := by decide +kernel
theorem line1502at48 : checked cache 15 0 2 48 16 = true := by decide +kernel
theorem line1502at64 : checked cache 15 0 2 64 16 = true := by decide +kernel
theorem line1502at80 : checked cache 15 0 2 80 16 = true := by decide +kernel
theorem line1502at96 : checked cache 15 0 2 96 16 = true := by decide +kernel
theorem line1502at112 : checked cache 15 0 2 112 16 = true := by decide +kernel
theorem line1502at128 : checked cache 15 0 2 128 16 = true := by decide +kernel
theorem line1502at144 : checked cache 15 0 2 144 16 = true := by decide +kernel
theorem line1502at160 : checked cache 15 0 2 160 16 = true := by decide +kernel
theorem line1502at176 : checked cache 15 0 2 176 16 = true := by decide +kernel
theorem line1502at192 : checked cache 15 0 2 192 16 = true := by decide +kernel
theorem line1502at208 : checked cache 15 0 2 208 16 = true := by decide +kernel
theorem line1502at224 : checked cache 15 0 2 224 16 = true := by decide +kernel
theorem line1502at240 : checked cache 15 0 2 240 16 = true := by decide +kernel
theorem line1502at256 : checked cache 15 0 2 256 16 = true := by decide +kernel
theorem line1502at272 : checked cache 15 0 2 272 16 = true := by decide +kernel
theorem line1502at288 : checked cache 15 0 2 288 16 = true := by decide +kernel
theorem line1502at304 : checked cache 15 0 2 304 16 = true := by decide +kernel
theorem line1502at320 : checked cache 15 0 2 320 16 = true := by decide +kernel

theorem safe1502 : Passed 15 0 2 :=
  pass_check (k:=336) (combine_check (x:=160) (y:=176) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1502at0 line1502at16) (combine_check (x:=16) (y:=32) line1502at32 (combine_check (x:=16) (y:=16) line1502at48 line1502at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1502at80 line1502at96) (combine_check (x:=16) (y:=32) line1502at112 (combine_check (x:=16) (y:=16) line1502at128 line1502at144)))) (combine_check (x:=80) (y:=96) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1502at160 line1502at176) (combine_check (x:=16) (y:=32) line1502at192 (combine_check (x:=16) (y:=16) line1502at208 line1502at224))) (combine_check (x:=48) (y:=48) (combine_check (x:=16) (y:=32) line1502at240 (combine_check (x:=16) (y:=16) line1502at256 line1502at272)) (combine_check (x:=16) (y:=32) line1502at288 (combine_check (x:=16) (y:=16) line1502at304 line1502at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1502
