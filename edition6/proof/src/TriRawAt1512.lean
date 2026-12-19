import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1512at0 : checked cache 15 1 2 0 16 = true := by decide +kernel
theorem line1512at16 : checked cache 15 1 2 16 16 = true := by decide +kernel
theorem line1512at32 : checked cache 15 1 2 32 16 = true := by decide +kernel
theorem line1512at48 : checked cache 15 1 2 48 16 = true := by decide +kernel
theorem line1512at64 : checked cache 15 1 2 64 16 = true := by decide +kernel
theorem line1512at80 : checked cache 15 1 2 80 16 = true := by decide +kernel
theorem line1512at96 : checked cache 15 1 2 96 16 = true := by decide +kernel
theorem line1512at112 : checked cache 15 1 2 112 16 = true := by decide +kernel
theorem line1512at128 : checked cache 15 1 2 128 16 = true := by decide +kernel
theorem line1512at144 : checked cache 15 1 2 144 16 = true := by decide +kernel
theorem line1512at160 : checked cache 15 1 2 160 16 = true := by decide +kernel
theorem line1512at176 : checked cache 15 1 2 176 16 = true := by decide +kernel
theorem line1512at192 : checked cache 15 1 2 192 16 = true := by decide +kernel
theorem line1512at208 : checked cache 15 1 2 208 16 = true := by decide +kernel
theorem line1512at224 : checked cache 15 1 2 224 16 = true := by decide +kernel
theorem line1512at240 : checked cache 15 1 2 240 16 = true := by decide +kernel
theorem line1512at256 : checked cache 15 1 2 256 16 = true := by decide +kernel
theorem line1512at272 : checked cache 15 1 2 272 16 = true := by decide +kernel
theorem line1512at288 : checked cache 15 1 2 288 16 = true := by decide +kernel
theorem line1512at304 : checked cache 15 1 2 304 16 = true := by decide +kernel
theorem line1512at320 : checked cache 15 1 2 320 16 = true := by decide +kernel

theorem safe1512 : Passed 15 1 2 :=
  pass_check (k:=336) (combine_check (x:=160) (y:=176) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1512at0 line1512at16) (combine_check (x:=16) (y:=32) line1512at32 (combine_check (x:=16) (y:=16) line1512at48 line1512at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1512at80 line1512at96) (combine_check (x:=16) (y:=32) line1512at112 (combine_check (x:=16) (y:=16) line1512at128 line1512at144)))) (combine_check (x:=80) (y:=96) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1512at160 line1512at176) (combine_check (x:=16) (y:=32) line1512at192 (combine_check (x:=16) (y:=16) line1512at208 line1512at224))) (combine_check (x:=48) (y:=48) (combine_check (x:=16) (y:=32) line1512at240 (combine_check (x:=16) (y:=16) line1512at256 line1512at272)) (combine_check (x:=16) (y:=32) line1512at288 (combine_check (x:=16) (y:=16) line1512at304 line1512at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1512
