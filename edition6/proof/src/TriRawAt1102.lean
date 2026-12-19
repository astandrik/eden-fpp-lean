import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1102at0 : checked cache 11 0 2 0 16 = true := by decide +kernel
theorem line1102at16 : checked cache 11 0 2 16 16 = true := by decide +kernel
theorem line1102at32 : checked cache 11 0 2 32 16 = true := by decide +kernel
theorem line1102at48 : checked cache 11 0 2 48 16 = true := by decide +kernel
theorem line1102at64 : checked cache 11 0 2 64 16 = true := by decide +kernel
theorem line1102at80 : checked cache 11 0 2 80 16 = true := by decide +kernel
theorem line1102at96 : checked cache 11 0 2 96 16 = true := by decide +kernel
theorem line1102at112 : checked cache 11 0 2 112 16 = true := by decide +kernel
theorem line1102at128 : checked cache 11 0 2 128 16 = true := by decide +kernel
theorem line1102at144 : checked cache 11 0 2 144 16 = true := by decide +kernel
theorem line1102at160 : checked cache 11 0 2 160 16 = true := by decide +kernel
theorem line1102at176 : checked cache 11 0 2 176 16 = true := by decide +kernel
theorem line1102at192 : checked cache 11 0 2 192 16 = true := by decide +kernel
theorem line1102at208 : checked cache 11 0 2 208 16 = true := by decide +kernel
theorem line1102at224 : checked cache 11 0 2 224 16 = true := by decide +kernel
theorem line1102at240 : checked cache 11 0 2 240 16 = true := by decide +kernel
theorem line1102at256 : checked cache 11 0 2 256 16 = true := by decide +kernel
theorem line1102at272 : checked cache 11 0 2 272 16 = true := by decide +kernel
theorem line1102at288 : checked cache 11 0 2 288 16 = true := by decide +kernel
theorem line1102at304 : checked cache 11 0 2 304 16 = true := by decide +kernel

theorem safe1102 : Passed 11 0 2 :=
  pass_check (k:=320) (combine_check (x:=160) (y:=160) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1102at0 line1102at16) (combine_check (x:=16) (y:=32) line1102at32 (combine_check (x:=16) (y:=16) line1102at48 line1102at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1102at80 line1102at96) (combine_check (x:=16) (y:=32) line1102at112 (combine_check (x:=16) (y:=16) line1102at128 line1102at144)))) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1102at160 line1102at176) (combine_check (x:=16) (y:=32) line1102at192 (combine_check (x:=16) (y:=16) line1102at208 line1102at224))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1102at240 line1102at256) (combine_check (x:=16) (y:=32) line1102at272 (combine_check (x:=16) (y:=16) line1102at288 line1102at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1102
