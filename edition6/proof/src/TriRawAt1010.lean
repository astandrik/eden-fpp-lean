import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1010at0 : checked cache 10 1 0 0 16 = true := by decide +kernel
theorem line1010at16 : checked cache 10 1 0 16 16 = true := by decide +kernel
theorem line1010at32 : checked cache 10 1 0 32 16 = true := by decide +kernel
theorem line1010at48 : checked cache 10 1 0 48 16 = true := by decide +kernel
theorem line1010at64 : checked cache 10 1 0 64 16 = true := by decide +kernel
theorem line1010at80 : checked cache 10 1 0 80 16 = true := by decide +kernel
theorem line1010at96 : checked cache 10 1 0 96 16 = true := by decide +kernel
theorem line1010at112 : checked cache 10 1 0 112 16 = true := by decide +kernel
theorem line1010at128 : checked cache 10 1 0 128 16 = true := by decide +kernel
theorem line1010at144 : checked cache 10 1 0 144 16 = true := by decide +kernel
theorem line1010at160 : checked cache 10 1 0 160 16 = true := by decide +kernel
theorem line1010at176 : checked cache 10 1 0 176 16 = true := by decide +kernel
theorem line1010at192 : checked cache 10 1 0 192 16 = true := by decide +kernel
theorem line1010at208 : checked cache 10 1 0 208 16 = true := by decide +kernel
theorem line1010at224 : checked cache 10 1 0 224 16 = true := by decide +kernel
theorem line1010at240 : checked cache 10 1 0 240 16 = true := by decide +kernel
theorem line1010at256 : checked cache 10 1 0 256 16 = true := by decide +kernel
theorem line1010at272 : checked cache 10 1 0 272 16 = true := by decide +kernel
theorem line1010at288 : checked cache 10 1 0 288 16 = true := by decide +kernel
theorem line1010at304 : checked cache 10 1 0 304 12 = true := by decide +kernel

theorem safe1010 : Passed 10 1 0 :=
  pass_check (k:=316) (combine_check (x:=160) (y:=156) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1010at0 line1010at16) (combine_check (x:=16) (y:=32) line1010at32 (combine_check (x:=16) (y:=16) line1010at48 line1010at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1010at80 line1010at96) (combine_check (x:=16) (y:=32) line1010at112 (combine_check (x:=16) (y:=16) line1010at128 line1010at144)))) (combine_check (x:=80) (y:=76) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1010at160 line1010at176) (combine_check (x:=16) (y:=32) line1010at192 (combine_check (x:=16) (y:=16) line1010at208 line1010at224))) (combine_check (x:=32) (y:=44) (combine_check (x:=16) (y:=16) line1010at240 line1010at256) (combine_check (x:=16) (y:=28) line1010at272 (combine_check (x:=16) (y:=12) line1010at288 line1010at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1010
