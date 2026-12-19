import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1501at0 : checked cache 15 0 1 0 16 = true := by decide +kernel
theorem line1501at16 : checked cache 15 0 1 16 16 = true := by decide +kernel
theorem line1501at32 : checked cache 15 0 1 32 16 = true := by decide +kernel
theorem line1501at48 : checked cache 15 0 1 48 16 = true := by decide +kernel
theorem line1501at64 : checked cache 15 0 1 64 16 = true := by decide +kernel
theorem line1501at80 : checked cache 15 0 1 80 16 = true := by decide +kernel
theorem line1501at96 : checked cache 15 0 1 96 16 = true := by decide +kernel
theorem line1501at112 : checked cache 15 0 1 112 16 = true := by decide +kernel
theorem line1501at128 : checked cache 15 0 1 128 16 = true := by decide +kernel
theorem line1501at144 : checked cache 15 0 1 144 16 = true := by decide +kernel
theorem line1501at160 : checked cache 15 0 1 160 16 = true := by decide +kernel
theorem line1501at176 : checked cache 15 0 1 176 16 = true := by decide +kernel
theorem line1501at192 : checked cache 15 0 1 192 16 = true := by decide +kernel
theorem line1501at208 : checked cache 15 0 1 208 16 = true := by decide +kernel
theorem line1501at224 : checked cache 15 0 1 224 16 = true := by decide +kernel
theorem line1501at240 : checked cache 15 0 1 240 16 = true := by decide +kernel
theorem line1501at256 : checked cache 15 0 1 256 16 = true := by decide +kernel
theorem line1501at272 : checked cache 15 0 1 272 16 = true := by decide +kernel
theorem line1501at288 : checked cache 15 0 1 288 16 = true := by decide +kernel
theorem line1501at304 : checked cache 15 0 1 304 16 = true := by decide +kernel
theorem line1501at320 : checked cache 15 0 1 320 16 = true := by decide +kernel

theorem safe1501 : Passed 15 0 1 :=
  pass_check (k:=336) (combine_check (x:=160) (y:=176) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1501at0 line1501at16) (combine_check (x:=16) (y:=32) line1501at32 (combine_check (x:=16) (y:=16) line1501at48 line1501at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1501at80 line1501at96) (combine_check (x:=16) (y:=32) line1501at112 (combine_check (x:=16) (y:=16) line1501at128 line1501at144)))) (combine_check (x:=80) (y:=96) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1501at160 line1501at176) (combine_check (x:=16) (y:=32) line1501at192 (combine_check (x:=16) (y:=16) line1501at208 line1501at224))) (combine_check (x:=48) (y:=48) (combine_check (x:=16) (y:=32) line1501at240 (combine_check (x:=16) (y:=16) line1501at256 line1501at272)) (combine_check (x:=16) (y:=32) line1501at288 (combine_check (x:=16) (y:=16) line1501at304 line1501at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1501
