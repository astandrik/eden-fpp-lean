import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1121at0 : checked cache 11 2 1 0 16 = true := by decide +kernel
theorem line1121at16 : checked cache 11 2 1 16 16 = true := by decide +kernel
theorem line1121at32 : checked cache 11 2 1 32 16 = true := by decide +kernel
theorem line1121at48 : checked cache 11 2 1 48 16 = true := by decide +kernel
theorem line1121at64 : checked cache 11 2 1 64 16 = true := by decide +kernel
theorem line1121at80 : checked cache 11 2 1 80 16 = true := by decide +kernel
theorem line1121at96 : checked cache 11 2 1 96 16 = true := by decide +kernel
theorem line1121at112 : checked cache 11 2 1 112 16 = true := by decide +kernel
theorem line1121at128 : checked cache 11 2 1 128 16 = true := by decide +kernel
theorem line1121at144 : checked cache 11 2 1 144 16 = true := by decide +kernel
theorem line1121at160 : checked cache 11 2 1 160 16 = true := by decide +kernel
theorem line1121at176 : checked cache 11 2 1 176 16 = true := by decide +kernel
theorem line1121at192 : checked cache 11 2 1 192 16 = true := by decide +kernel
theorem line1121at208 : checked cache 11 2 1 208 16 = true := by decide +kernel
theorem line1121at224 : checked cache 11 2 1 224 16 = true := by decide +kernel
theorem line1121at240 : checked cache 11 2 1 240 16 = true := by decide +kernel
theorem line1121at256 : checked cache 11 2 1 256 16 = true := by decide +kernel
theorem line1121at272 : checked cache 11 2 1 272 16 = true := by decide +kernel
theorem line1121at288 : checked cache 11 2 1 288 16 = true := by decide +kernel
theorem line1121at304 : checked cache 11 2 1 304 16 = true := by decide +kernel

theorem safe1121 : Passed 11 2 1 :=
  pass_check (k:=320) (combine_check (x:=160) (y:=160) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1121at0 line1121at16) (combine_check (x:=16) (y:=32) line1121at32 (combine_check (x:=16) (y:=16) line1121at48 line1121at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1121at80 line1121at96) (combine_check (x:=16) (y:=32) line1121at112 (combine_check (x:=16) (y:=16) line1121at128 line1121at144)))) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1121at160 line1121at176) (combine_check (x:=16) (y:=32) line1121at192 (combine_check (x:=16) (y:=16) line1121at208 line1121at224))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1121at240 line1121at256) (combine_check (x:=16) (y:=32) line1121at272 (combine_check (x:=16) (y:=16) line1121at288 line1121at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1121
