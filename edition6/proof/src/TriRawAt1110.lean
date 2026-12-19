import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1110at0 : checked cache 11 1 0 0 16 = true := by decide +kernel
theorem line1110at16 : checked cache 11 1 0 16 16 = true := by decide +kernel
theorem line1110at32 : checked cache 11 1 0 32 16 = true := by decide +kernel
theorem line1110at48 : checked cache 11 1 0 48 16 = true := by decide +kernel
theorem line1110at64 : checked cache 11 1 0 64 16 = true := by decide +kernel
theorem line1110at80 : checked cache 11 1 0 80 16 = true := by decide +kernel
theorem line1110at96 : checked cache 11 1 0 96 16 = true := by decide +kernel
theorem line1110at112 : checked cache 11 1 0 112 16 = true := by decide +kernel
theorem line1110at128 : checked cache 11 1 0 128 16 = true := by decide +kernel
theorem line1110at144 : checked cache 11 1 0 144 16 = true := by decide +kernel
theorem line1110at160 : checked cache 11 1 0 160 16 = true := by decide +kernel
theorem line1110at176 : checked cache 11 1 0 176 16 = true := by decide +kernel
theorem line1110at192 : checked cache 11 1 0 192 16 = true := by decide +kernel
theorem line1110at208 : checked cache 11 1 0 208 16 = true := by decide +kernel
theorem line1110at224 : checked cache 11 1 0 224 16 = true := by decide +kernel
theorem line1110at240 : checked cache 11 1 0 240 16 = true := by decide +kernel
theorem line1110at256 : checked cache 11 1 0 256 16 = true := by decide +kernel
theorem line1110at272 : checked cache 11 1 0 272 16 = true := by decide +kernel
theorem line1110at288 : checked cache 11 1 0 288 16 = true := by decide +kernel
theorem line1110at304 : checked cache 11 1 0 304 16 = true := by decide +kernel

theorem safe1110 : Passed 11 1 0 :=
  pass_check (k:=320) (combine_check (x:=160) (y:=160) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1110at0 line1110at16) (combine_check (x:=16) (y:=32) line1110at32 (combine_check (x:=16) (y:=16) line1110at48 line1110at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1110at80 line1110at96) (combine_check (x:=16) (y:=32) line1110at112 (combine_check (x:=16) (y:=16) line1110at128 line1110at144)))) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1110at160 line1110at176) (combine_check (x:=16) (y:=32) line1110at192 (combine_check (x:=16) (y:=16) line1110at208 line1110at224))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1110at240 line1110at256) (combine_check (x:=16) (y:=32) line1110at272 (combine_check (x:=16) (y:=16) line1110at288 line1110at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1110
