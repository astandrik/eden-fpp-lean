import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1101at0 : checked cache 11 0 1 0 16 = true := by decide +kernel
theorem line1101at16 : checked cache 11 0 1 16 16 = true := by decide +kernel
theorem line1101at32 : checked cache 11 0 1 32 16 = true := by decide +kernel
theorem line1101at48 : checked cache 11 0 1 48 16 = true := by decide +kernel
theorem line1101at64 : checked cache 11 0 1 64 16 = true := by decide +kernel
theorem line1101at80 : checked cache 11 0 1 80 16 = true := by decide +kernel
theorem line1101at96 : checked cache 11 0 1 96 16 = true := by decide +kernel
theorem line1101at112 : checked cache 11 0 1 112 16 = true := by decide +kernel
theorem line1101at128 : checked cache 11 0 1 128 16 = true := by decide +kernel
theorem line1101at144 : checked cache 11 0 1 144 16 = true := by decide +kernel
theorem line1101at160 : checked cache 11 0 1 160 16 = true := by decide +kernel
theorem line1101at176 : checked cache 11 0 1 176 16 = true := by decide +kernel
theorem line1101at192 : checked cache 11 0 1 192 16 = true := by decide +kernel
theorem line1101at208 : checked cache 11 0 1 208 16 = true := by decide +kernel
theorem line1101at224 : checked cache 11 0 1 224 16 = true := by decide +kernel
theorem line1101at240 : checked cache 11 0 1 240 16 = true := by decide +kernel
theorem line1101at256 : checked cache 11 0 1 256 16 = true := by decide +kernel
theorem line1101at272 : checked cache 11 0 1 272 16 = true := by decide +kernel
theorem line1101at288 : checked cache 11 0 1 288 16 = true := by decide +kernel
theorem line1101at304 : checked cache 11 0 1 304 16 = true := by decide +kernel

theorem safe1101 : Passed 11 0 1 :=
  pass_check (k:=320) (combine_check (x:=160) (y:=160) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1101at0 line1101at16) (combine_check (x:=16) (y:=32) line1101at32 (combine_check (x:=16) (y:=16) line1101at48 line1101at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1101at80 line1101at96) (combine_check (x:=16) (y:=32) line1101at112 (combine_check (x:=16) (y:=16) line1101at128 line1101at144)))) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1101at160 line1101at176) (combine_check (x:=16) (y:=32) line1101at192 (combine_check (x:=16) (y:=16) line1101at208 line1101at224))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1101at240 line1101at256) (combine_check (x:=16) (y:=32) line1101at272 (combine_check (x:=16) (y:=16) line1101at288 line1101at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1101
