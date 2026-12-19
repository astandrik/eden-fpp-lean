import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0812at0 : checked cache 8 1 2 0 16 = true := by decide +kernel
theorem line0812at16 : checked cache 8 1 2 16 16 = true := by decide +kernel
theorem line0812at32 : checked cache 8 1 2 32 16 = true := by decide +kernel
theorem line0812at48 : checked cache 8 1 2 48 16 = true := by decide +kernel
theorem line0812at64 : checked cache 8 1 2 64 16 = true := by decide +kernel
theorem line0812at80 : checked cache 8 1 2 80 16 = true := by decide +kernel
theorem line0812at96 : checked cache 8 1 2 96 16 = true := by decide +kernel
theorem line0812at112 : checked cache 8 1 2 112 16 = true := by decide +kernel
theorem line0812at128 : checked cache 8 1 2 128 16 = true := by decide +kernel
theorem line0812at144 : checked cache 8 1 2 144 16 = true := by decide +kernel
theorem line0812at160 : checked cache 8 1 2 160 16 = true := by decide +kernel
theorem line0812at176 : checked cache 8 1 2 176 16 = true := by decide +kernel
theorem line0812at192 : checked cache 8 1 2 192 16 = true := by decide +kernel
theorem line0812at208 : checked cache 8 1 2 208 16 = true := by decide +kernel
theorem line0812at224 : checked cache 8 1 2 224 16 = true := by decide +kernel
theorem line0812at240 : checked cache 8 1 2 240 16 = true := by decide +kernel
theorem line0812at256 : checked cache 8 1 2 256 16 = true := by decide +kernel
theorem line0812at272 : checked cache 8 1 2 272 16 = true := by decide +kernel
theorem line0812at288 : checked cache 8 1 2 288 16 = true := by decide +kernel
theorem line0812at304 : checked cache 8 1 2 304 4 = true := by decide +kernel

theorem safe0812 : Passed 8 1 2 :=
  pass_check (k:=308) (combine_check (x:=160) (y:=148) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0812at0 line0812at16) (combine_check (x:=16) (y:=32) line0812at32 (combine_check (x:=16) (y:=16) line0812at48 line0812at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0812at80 line0812at96) (combine_check (x:=16) (y:=32) line0812at112 (combine_check (x:=16) (y:=16) line0812at128 line0812at144)))) (combine_check (x:=80) (y:=68) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0812at160 line0812at176) (combine_check (x:=16) (y:=32) line0812at192 (combine_check (x:=16) (y:=16) line0812at208 line0812at224))) (combine_check (x:=32) (y:=36) (combine_check (x:=16) (y:=16) line0812at240 line0812at256) (combine_check (x:=16) (y:=20) line0812at272 (combine_check (x:=16) (y:=4) line0812at288 line0812at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0812
