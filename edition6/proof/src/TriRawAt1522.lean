import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1522at0 : checked cache 15 2 2 0 16 = true := by decide +kernel
theorem line1522at16 : checked cache 15 2 2 16 16 = true := by decide +kernel
theorem line1522at32 : checked cache 15 2 2 32 16 = true := by decide +kernel
theorem line1522at48 : checked cache 15 2 2 48 16 = true := by decide +kernel
theorem line1522at64 : checked cache 15 2 2 64 16 = true := by decide +kernel
theorem line1522at80 : checked cache 15 2 2 80 16 = true := by decide +kernel
theorem line1522at96 : checked cache 15 2 2 96 16 = true := by decide +kernel
theorem line1522at112 : checked cache 15 2 2 112 16 = true := by decide +kernel
theorem line1522at128 : checked cache 15 2 2 128 16 = true := by decide +kernel
theorem line1522at144 : checked cache 15 2 2 144 16 = true := by decide +kernel
theorem line1522at160 : checked cache 15 2 2 160 16 = true := by decide +kernel
theorem line1522at176 : checked cache 15 2 2 176 16 = true := by decide +kernel
theorem line1522at192 : checked cache 15 2 2 192 16 = true := by decide +kernel
theorem line1522at208 : checked cache 15 2 2 208 16 = true := by decide +kernel
theorem line1522at224 : checked cache 15 2 2 224 16 = true := by decide +kernel
theorem line1522at240 : checked cache 15 2 2 240 16 = true := by decide +kernel
theorem line1522at256 : checked cache 15 2 2 256 16 = true := by decide +kernel
theorem line1522at272 : checked cache 15 2 2 272 16 = true := by decide +kernel
theorem line1522at288 : checked cache 15 2 2 288 16 = true := by decide +kernel
theorem line1522at304 : checked cache 15 2 2 304 16 = true := by decide +kernel
theorem line1522at320 : checked cache 15 2 2 320 16 = true := by decide +kernel

theorem safe1522 : Passed 15 2 2 :=
  pass_check (k:=336) (combine_check (x:=160) (y:=176) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1522at0 line1522at16) (combine_check (x:=16) (y:=32) line1522at32 (combine_check (x:=16) (y:=16) line1522at48 line1522at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1522at80 line1522at96) (combine_check (x:=16) (y:=32) line1522at112 (combine_check (x:=16) (y:=16) line1522at128 line1522at144)))) (combine_check (x:=80) (y:=96) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1522at160 line1522at176) (combine_check (x:=16) (y:=32) line1522at192 (combine_check (x:=16) (y:=16) line1522at208 line1522at224))) (combine_check (x:=48) (y:=48) (combine_check (x:=16) (y:=32) line1522at240 (combine_check (x:=16) (y:=16) line1522at256 line1522at272)) (combine_check (x:=16) (y:=32) line1522at288 (combine_check (x:=16) (y:=16) line1522at304 line1522at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1522
