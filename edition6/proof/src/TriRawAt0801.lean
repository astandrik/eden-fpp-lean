import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0801at0 : checked cache 8 0 1 0 16 = true := by decide +kernel
theorem line0801at16 : checked cache 8 0 1 16 16 = true := by decide +kernel
theorem line0801at32 : checked cache 8 0 1 32 16 = true := by decide +kernel
theorem line0801at48 : checked cache 8 0 1 48 16 = true := by decide +kernel
theorem line0801at64 : checked cache 8 0 1 64 16 = true := by decide +kernel
theorem line0801at80 : checked cache 8 0 1 80 16 = true := by decide +kernel
theorem line0801at96 : checked cache 8 0 1 96 16 = true := by decide +kernel
theorem line0801at112 : checked cache 8 0 1 112 16 = true := by decide +kernel
theorem line0801at128 : checked cache 8 0 1 128 16 = true := by decide +kernel
theorem line0801at144 : checked cache 8 0 1 144 16 = true := by decide +kernel
theorem line0801at160 : checked cache 8 0 1 160 16 = true := by decide +kernel
theorem line0801at176 : checked cache 8 0 1 176 16 = true := by decide +kernel
theorem line0801at192 : checked cache 8 0 1 192 16 = true := by decide +kernel
theorem line0801at208 : checked cache 8 0 1 208 16 = true := by decide +kernel
theorem line0801at224 : checked cache 8 0 1 224 16 = true := by decide +kernel
theorem line0801at240 : checked cache 8 0 1 240 16 = true := by decide +kernel
theorem line0801at256 : checked cache 8 0 1 256 16 = true := by decide +kernel
theorem line0801at272 : checked cache 8 0 1 272 16 = true := by decide +kernel
theorem line0801at288 : checked cache 8 0 1 288 16 = true := by decide +kernel
theorem line0801at304 : checked cache 8 0 1 304 4 = true := by decide +kernel

theorem safe0801 : Passed 8 0 1 :=
  pass_check (k:=308) (combine_check (x:=160) (y:=148) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0801at0 line0801at16) (combine_check (x:=16) (y:=32) line0801at32 (combine_check (x:=16) (y:=16) line0801at48 line0801at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0801at80 line0801at96) (combine_check (x:=16) (y:=32) line0801at112 (combine_check (x:=16) (y:=16) line0801at128 line0801at144)))) (combine_check (x:=80) (y:=68) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0801at160 line0801at176) (combine_check (x:=16) (y:=32) line0801at192 (combine_check (x:=16) (y:=16) line0801at208 line0801at224))) (combine_check (x:=32) (y:=36) (combine_check (x:=16) (y:=16) line0801at240 line0801at256) (combine_check (x:=16) (y:=20) line0801at272 (combine_check (x:=16) (y:=4) line0801at288 line0801at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0801
