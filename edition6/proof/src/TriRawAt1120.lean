import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1120at0 : checked cache 11 2 0 0 16 = true := by decide +kernel
theorem line1120at16 : checked cache 11 2 0 16 16 = true := by decide +kernel
theorem line1120at32 : checked cache 11 2 0 32 16 = true := by decide +kernel
theorem line1120at48 : checked cache 11 2 0 48 16 = true := by decide +kernel
theorem line1120at64 : checked cache 11 2 0 64 16 = true := by decide +kernel
theorem line1120at80 : checked cache 11 2 0 80 16 = true := by decide +kernel
theorem line1120at96 : checked cache 11 2 0 96 16 = true := by decide +kernel
theorem line1120at112 : checked cache 11 2 0 112 16 = true := by decide +kernel
theorem line1120at128 : checked cache 11 2 0 128 16 = true := by decide +kernel
theorem line1120at144 : checked cache 11 2 0 144 16 = true := by decide +kernel
theorem line1120at160 : checked cache 11 2 0 160 16 = true := by decide +kernel
theorem line1120at176 : checked cache 11 2 0 176 16 = true := by decide +kernel
theorem line1120at192 : checked cache 11 2 0 192 16 = true := by decide +kernel
theorem line1120at208 : checked cache 11 2 0 208 16 = true := by decide +kernel
theorem line1120at224 : checked cache 11 2 0 224 16 = true := by decide +kernel
theorem line1120at240 : checked cache 11 2 0 240 16 = true := by decide +kernel
theorem line1120at256 : checked cache 11 2 0 256 16 = true := by decide +kernel
theorem line1120at272 : checked cache 11 2 0 272 16 = true := by decide +kernel
theorem line1120at288 : checked cache 11 2 0 288 16 = true := by decide +kernel
theorem line1120at304 : checked cache 11 2 0 304 16 = true := by decide +kernel

theorem safe1120 : Passed 11 2 0 :=
  pass_check (k:=320) (combine_check (x:=160) (y:=160) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1120at0 line1120at16) (combine_check (x:=16) (y:=32) line1120at32 (combine_check (x:=16) (y:=16) line1120at48 line1120at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1120at80 line1120at96) (combine_check (x:=16) (y:=32) line1120at112 (combine_check (x:=16) (y:=16) line1120at128 line1120at144)))) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1120at160 line1120at176) (combine_check (x:=16) (y:=32) line1120at192 (combine_check (x:=16) (y:=16) line1120at208 line1120at224))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1120at240 line1120at256) (combine_check (x:=16) (y:=32) line1120at272 (combine_check (x:=16) (y:=16) line1120at288 line1120at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1120
