import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1021at0 : checked cache 10 2 1 0 16 = true := by decide +kernel
theorem line1021at16 : checked cache 10 2 1 16 16 = true := by decide +kernel
theorem line1021at32 : checked cache 10 2 1 32 16 = true := by decide +kernel
theorem line1021at48 : checked cache 10 2 1 48 16 = true := by decide +kernel
theorem line1021at64 : checked cache 10 2 1 64 16 = true := by decide +kernel
theorem line1021at80 : checked cache 10 2 1 80 16 = true := by decide +kernel
theorem line1021at96 : checked cache 10 2 1 96 16 = true := by decide +kernel
theorem line1021at112 : checked cache 10 2 1 112 16 = true := by decide +kernel
theorem line1021at128 : checked cache 10 2 1 128 16 = true := by decide +kernel
theorem line1021at144 : checked cache 10 2 1 144 16 = true := by decide +kernel
theorem line1021at160 : checked cache 10 2 1 160 16 = true := by decide +kernel
theorem line1021at176 : checked cache 10 2 1 176 16 = true := by decide +kernel
theorem line1021at192 : checked cache 10 2 1 192 16 = true := by decide +kernel
theorem line1021at208 : checked cache 10 2 1 208 16 = true := by decide +kernel
theorem line1021at224 : checked cache 10 2 1 224 16 = true := by decide +kernel
theorem line1021at240 : checked cache 10 2 1 240 16 = true := by decide +kernel
theorem line1021at256 : checked cache 10 2 1 256 16 = true := by decide +kernel
theorem line1021at272 : checked cache 10 2 1 272 16 = true := by decide +kernel
theorem line1021at288 : checked cache 10 2 1 288 16 = true := by decide +kernel
theorem line1021at304 : checked cache 10 2 1 304 12 = true := by decide +kernel

theorem safe1021 : Passed 10 2 1 :=
  pass_check (k:=316) (combine_check (x:=160) (y:=156) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1021at0 line1021at16) (combine_check (x:=16) (y:=32) line1021at32 (combine_check (x:=16) (y:=16) line1021at48 line1021at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1021at80 line1021at96) (combine_check (x:=16) (y:=32) line1021at112 (combine_check (x:=16) (y:=16) line1021at128 line1021at144)))) (combine_check (x:=80) (y:=76) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1021at160 line1021at176) (combine_check (x:=16) (y:=32) line1021at192 (combine_check (x:=16) (y:=16) line1021at208 line1021at224))) (combine_check (x:=32) (y:=44) (combine_check (x:=16) (y:=16) line1021at240 line1021at256) (combine_check (x:=16) (y:=28) line1021at272 (combine_check (x:=16) (y:=12) line1021at288 line1021at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1021
