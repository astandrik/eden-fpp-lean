import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0802at0 : checked cache 8 0 2 0 16 = true := by decide +kernel
theorem line0802at16 : checked cache 8 0 2 16 16 = true := by decide +kernel
theorem line0802at32 : checked cache 8 0 2 32 16 = true := by decide +kernel
theorem line0802at48 : checked cache 8 0 2 48 16 = true := by decide +kernel
theorem line0802at64 : checked cache 8 0 2 64 16 = true := by decide +kernel
theorem line0802at80 : checked cache 8 0 2 80 16 = true := by decide +kernel
theorem line0802at96 : checked cache 8 0 2 96 16 = true := by decide +kernel
theorem line0802at112 : checked cache 8 0 2 112 16 = true := by decide +kernel
theorem line0802at128 : checked cache 8 0 2 128 16 = true := by decide +kernel
theorem line0802at144 : checked cache 8 0 2 144 16 = true := by decide +kernel
theorem line0802at160 : checked cache 8 0 2 160 16 = true := by decide +kernel
theorem line0802at176 : checked cache 8 0 2 176 16 = true := by decide +kernel
theorem line0802at192 : checked cache 8 0 2 192 16 = true := by decide +kernel
theorem line0802at208 : checked cache 8 0 2 208 16 = true := by decide +kernel
theorem line0802at224 : checked cache 8 0 2 224 16 = true := by decide +kernel
theorem line0802at240 : checked cache 8 0 2 240 16 = true := by decide +kernel
theorem line0802at256 : checked cache 8 0 2 256 16 = true := by decide +kernel
theorem line0802at272 : checked cache 8 0 2 272 16 = true := by decide +kernel
theorem line0802at288 : checked cache 8 0 2 288 16 = true := by decide +kernel
theorem line0802at304 : checked cache 8 0 2 304 4 = true := by decide +kernel

theorem safe0802 : Passed 8 0 2 :=
  pass_check (k:=308) (combine_check (x:=160) (y:=148) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0802at0 line0802at16) (combine_check (x:=16) (y:=32) line0802at32 (combine_check (x:=16) (y:=16) line0802at48 line0802at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0802at80 line0802at96) (combine_check (x:=16) (y:=32) line0802at112 (combine_check (x:=16) (y:=16) line0802at128 line0802at144)))) (combine_check (x:=80) (y:=68) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0802at160 line0802at176) (combine_check (x:=16) (y:=32) line0802at192 (combine_check (x:=16) (y:=16) line0802at208 line0802at224))) (combine_check (x:=32) (y:=36) (combine_check (x:=16) (y:=16) line0802at240 line0802at256) (combine_check (x:=16) (y:=20) line0802at272 (combine_check (x:=16) (y:=4) line0802at288 line0802at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0802
