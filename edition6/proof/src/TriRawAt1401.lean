import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1401at0 : checked cache 14 0 1 0 16 = true := by decide +kernel
theorem line1401at16 : checked cache 14 0 1 16 16 = true := by decide +kernel
theorem line1401at32 : checked cache 14 0 1 32 16 = true := by decide +kernel
theorem line1401at48 : checked cache 14 0 1 48 16 = true := by decide +kernel
theorem line1401at64 : checked cache 14 0 1 64 16 = true := by decide +kernel
theorem line1401at80 : checked cache 14 0 1 80 16 = true := by decide +kernel
theorem line1401at96 : checked cache 14 0 1 96 16 = true := by decide +kernel
theorem line1401at112 : checked cache 14 0 1 112 16 = true := by decide +kernel
theorem line1401at128 : checked cache 14 0 1 128 16 = true := by decide +kernel
theorem line1401at144 : checked cache 14 0 1 144 16 = true := by decide +kernel
theorem line1401at160 : checked cache 14 0 1 160 16 = true := by decide +kernel
theorem line1401at176 : checked cache 14 0 1 176 16 = true := by decide +kernel
theorem line1401at192 : checked cache 14 0 1 192 16 = true := by decide +kernel
theorem line1401at208 : checked cache 14 0 1 208 16 = true := by decide +kernel
theorem line1401at224 : checked cache 14 0 1 224 16 = true := by decide +kernel
theorem line1401at240 : checked cache 14 0 1 240 16 = true := by decide +kernel
theorem line1401at256 : checked cache 14 0 1 256 16 = true := by decide +kernel
theorem line1401at272 : checked cache 14 0 1 272 16 = true := by decide +kernel
theorem line1401at288 : checked cache 14 0 1 288 16 = true := by decide +kernel
theorem line1401at304 : checked cache 14 0 1 304 16 = true := by decide +kernel
theorem line1401at320 : checked cache 14 0 1 320 12 = true := by decide +kernel

theorem safe1401 : Passed 14 0 1 :=
  pass_check (k:=332) (combine_check (x:=160) (y:=172) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1401at0 line1401at16) (combine_check (x:=16) (y:=32) line1401at32 (combine_check (x:=16) (y:=16) line1401at48 line1401at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1401at80 line1401at96) (combine_check (x:=16) (y:=32) line1401at112 (combine_check (x:=16) (y:=16) line1401at128 line1401at144)))) (combine_check (x:=80) (y:=92) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1401at160 line1401at176) (combine_check (x:=16) (y:=32) line1401at192 (combine_check (x:=16) (y:=16) line1401at208 line1401at224))) (combine_check (x:=48) (y:=44) (combine_check (x:=16) (y:=32) line1401at240 (combine_check (x:=16) (y:=16) line1401at256 line1401at272)) (combine_check (x:=16) (y:=28) line1401at288 (combine_check (x:=16) (y:=12) line1401at304 line1401at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1401
