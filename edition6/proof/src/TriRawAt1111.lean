import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1111at0 : checked cache 11 1 1 0 16 = true := by decide +kernel
theorem line1111at16 : checked cache 11 1 1 16 16 = true := by decide +kernel
theorem line1111at32 : checked cache 11 1 1 32 16 = true := by decide +kernel
theorem line1111at48 : checked cache 11 1 1 48 16 = true := by decide +kernel
theorem line1111at64 : checked cache 11 1 1 64 16 = true := by decide +kernel
theorem line1111at80 : checked cache 11 1 1 80 16 = true := by decide +kernel
theorem line1111at96 : checked cache 11 1 1 96 16 = true := by decide +kernel
theorem line1111at112 : checked cache 11 1 1 112 16 = true := by decide +kernel
theorem line1111at128 : checked cache 11 1 1 128 16 = true := by decide +kernel
theorem line1111at144 : checked cache 11 1 1 144 16 = true := by decide +kernel
theorem line1111at160 : checked cache 11 1 1 160 16 = true := by decide +kernel
theorem line1111at176 : checked cache 11 1 1 176 16 = true := by decide +kernel
theorem line1111at192 : checked cache 11 1 1 192 16 = true := by decide +kernel
theorem line1111at208 : checked cache 11 1 1 208 16 = true := by decide +kernel
theorem line1111at224 : checked cache 11 1 1 224 16 = true := by decide +kernel
theorem line1111at240 : checked cache 11 1 1 240 16 = true := by decide +kernel
theorem line1111at256 : checked cache 11 1 1 256 16 = true := by decide +kernel
theorem line1111at272 : checked cache 11 1 1 272 16 = true := by decide +kernel
theorem line1111at288 : checked cache 11 1 1 288 16 = true := by decide +kernel
theorem line1111at304 : checked cache 11 1 1 304 16 = true := by decide +kernel

theorem safe1111 : Passed 11 1 1 :=
  pass_check (k:=320) (combine_check (x:=160) (y:=160) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1111at0 line1111at16) (combine_check (x:=16) (y:=32) line1111at32 (combine_check (x:=16) (y:=16) line1111at48 line1111at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1111at80 line1111at96) (combine_check (x:=16) (y:=32) line1111at112 (combine_check (x:=16) (y:=16) line1111at128 line1111at144)))) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1111at160 line1111at176) (combine_check (x:=16) (y:=32) line1111at192 (combine_check (x:=16) (y:=16) line1111at208 line1111at224))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1111at240 line1111at256) (combine_check (x:=16) (y:=32) line1111at272 (combine_check (x:=16) (y:=16) line1111at288 line1111at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1111
