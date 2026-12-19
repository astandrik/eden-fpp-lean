import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1511at0 : checked cache 15 1 1 0 16 = true := by decide +kernel
theorem line1511at16 : checked cache 15 1 1 16 16 = true := by decide +kernel
theorem line1511at32 : checked cache 15 1 1 32 16 = true := by decide +kernel
theorem line1511at48 : checked cache 15 1 1 48 16 = true := by decide +kernel
theorem line1511at64 : checked cache 15 1 1 64 16 = true := by decide +kernel
theorem line1511at80 : checked cache 15 1 1 80 16 = true := by decide +kernel
theorem line1511at96 : checked cache 15 1 1 96 16 = true := by decide +kernel
theorem line1511at112 : checked cache 15 1 1 112 16 = true := by decide +kernel
theorem line1511at128 : checked cache 15 1 1 128 16 = true := by decide +kernel
theorem line1511at144 : checked cache 15 1 1 144 16 = true := by decide +kernel
theorem line1511at160 : checked cache 15 1 1 160 16 = true := by decide +kernel
theorem line1511at176 : checked cache 15 1 1 176 16 = true := by decide +kernel
theorem line1511at192 : checked cache 15 1 1 192 16 = true := by decide +kernel
theorem line1511at208 : checked cache 15 1 1 208 16 = true := by decide +kernel
theorem line1511at224 : checked cache 15 1 1 224 16 = true := by decide +kernel
theorem line1511at240 : checked cache 15 1 1 240 16 = true := by decide +kernel
theorem line1511at256 : checked cache 15 1 1 256 16 = true := by decide +kernel
theorem line1511at272 : checked cache 15 1 1 272 16 = true := by decide +kernel
theorem line1511at288 : checked cache 15 1 1 288 16 = true := by decide +kernel
theorem line1511at304 : checked cache 15 1 1 304 16 = true := by decide +kernel
theorem line1511at320 : checked cache 15 1 1 320 16 = true := by decide +kernel

theorem safe1511 : Passed 15 1 1 :=
  pass_check (k:=336) (combine_check (x:=160) (y:=176) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1511at0 line1511at16) (combine_check (x:=16) (y:=32) line1511at32 (combine_check (x:=16) (y:=16) line1511at48 line1511at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1511at80 line1511at96) (combine_check (x:=16) (y:=32) line1511at112 (combine_check (x:=16) (y:=16) line1511at128 line1511at144)))) (combine_check (x:=80) (y:=96) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1511at160 line1511at176) (combine_check (x:=16) (y:=32) line1511at192 (combine_check (x:=16) (y:=16) line1511at208 line1511at224))) (combine_check (x:=48) (y:=48) (combine_check (x:=16) (y:=32) line1511at240 (combine_check (x:=16) (y:=16) line1511at256 line1511at272)) (combine_check (x:=16) (y:=32) line1511at288 (combine_check (x:=16) (y:=16) line1511at304 line1511at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1511
