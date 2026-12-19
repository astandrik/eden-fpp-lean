import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0401at0 : checked cache 4 0 1 0 16 = true := by decide +kernel
theorem line0401at16 : checked cache 4 0 1 16 16 = true := by decide +kernel
theorem line0401at32 : checked cache 4 0 1 32 16 = true := by decide +kernel
theorem line0401at48 : checked cache 4 0 1 48 16 = true := by decide +kernel
theorem line0401at64 : checked cache 4 0 1 64 16 = true := by decide +kernel
theorem line0401at80 : checked cache 4 0 1 80 16 = true := by decide +kernel
theorem line0401at96 : checked cache 4 0 1 96 16 = true := by decide +kernel
theorem line0401at112 : checked cache 4 0 1 112 16 = true := by decide +kernel
theorem line0401at128 : checked cache 4 0 1 128 16 = true := by decide +kernel
theorem line0401at144 : checked cache 4 0 1 144 16 = true := by decide +kernel
theorem line0401at160 : checked cache 4 0 1 160 16 = true := by decide +kernel
theorem line0401at176 : checked cache 4 0 1 176 16 = true := by decide +kernel
theorem line0401at192 : checked cache 4 0 1 192 16 = true := by decide +kernel
theorem line0401at208 : checked cache 4 0 1 208 16 = true := by decide +kernel
theorem line0401at224 : checked cache 4 0 1 224 16 = true := by decide +kernel
theorem line0401at240 : checked cache 4 0 1 240 16 = true := by decide +kernel
theorem line0401at256 : checked cache 4 0 1 256 16 = true := by decide +kernel
theorem line0401at272 : checked cache 4 0 1 272 16 = true := by decide +kernel
theorem line0401at288 : checked cache 4 0 1 288 4 = true := by decide +kernel

theorem safe0401 : Passed 4 0 1 :=
  pass_check (k:=292) (combine_check (x:=144) (y:=148) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0401at0 line0401at16) (combine_check (x:=16) (y:=16) line0401at32 line0401at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0401at64 line0401at80) (combine_check (x:=16) (y:=32) line0401at96 (combine_check (x:=16) (y:=16) line0401at112 line0401at128)))) (combine_check (x:=80) (y:=68) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0401at144 line0401at160) (combine_check (x:=16) (y:=32) line0401at176 (combine_check (x:=16) (y:=16) line0401at192 line0401at208))) (combine_check (x:=32) (y:=36) (combine_check (x:=16) (y:=16) line0401at224 line0401at240) (combine_check (x:=16) (y:=20) line0401at256 (combine_check (x:=16) (y:=4) line0401at272 line0401at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0401
