import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1521at0 : checked cache 15 2 1 0 16 = true := by decide +kernel
theorem line1521at16 : checked cache 15 2 1 16 16 = true := by decide +kernel
theorem line1521at32 : checked cache 15 2 1 32 16 = true := by decide +kernel
theorem line1521at48 : checked cache 15 2 1 48 16 = true := by decide +kernel
theorem line1521at64 : checked cache 15 2 1 64 16 = true := by decide +kernel
theorem line1521at80 : checked cache 15 2 1 80 16 = true := by decide +kernel
theorem line1521at96 : checked cache 15 2 1 96 16 = true := by decide +kernel
theorem line1521at112 : checked cache 15 2 1 112 16 = true := by decide +kernel
theorem line1521at128 : checked cache 15 2 1 128 16 = true := by decide +kernel
theorem line1521at144 : checked cache 15 2 1 144 16 = true := by decide +kernel
theorem line1521at160 : checked cache 15 2 1 160 16 = true := by decide +kernel
theorem line1521at176 : checked cache 15 2 1 176 16 = true := by decide +kernel
theorem line1521at192 : checked cache 15 2 1 192 16 = true := by decide +kernel
theorem line1521at208 : checked cache 15 2 1 208 16 = true := by decide +kernel
theorem line1521at224 : checked cache 15 2 1 224 16 = true := by decide +kernel
theorem line1521at240 : checked cache 15 2 1 240 16 = true := by decide +kernel
theorem line1521at256 : checked cache 15 2 1 256 16 = true := by decide +kernel
theorem line1521at272 : checked cache 15 2 1 272 16 = true := by decide +kernel
theorem line1521at288 : checked cache 15 2 1 288 16 = true := by decide +kernel
theorem line1521at304 : checked cache 15 2 1 304 16 = true := by decide +kernel
theorem line1521at320 : checked cache 15 2 1 320 16 = true := by decide +kernel

theorem safe1521 : Passed 15 2 1 :=
  pass_check (k:=336) (combine_check (x:=160) (y:=176) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1521at0 line1521at16) (combine_check (x:=16) (y:=32) line1521at32 (combine_check (x:=16) (y:=16) line1521at48 line1521at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1521at80 line1521at96) (combine_check (x:=16) (y:=32) line1521at112 (combine_check (x:=16) (y:=16) line1521at128 line1521at144)))) (combine_check (x:=80) (y:=96) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1521at160 line1521at176) (combine_check (x:=16) (y:=32) line1521at192 (combine_check (x:=16) (y:=16) line1521at208 line1521at224))) (combine_check (x:=48) (y:=48) (combine_check (x:=16) (y:=32) line1521at240 (combine_check (x:=16) (y:=16) line1521at256 line1521at272)) (combine_check (x:=16) (y:=32) line1521at288 (combine_check (x:=16) (y:=16) line1521at304 line1521at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1521
