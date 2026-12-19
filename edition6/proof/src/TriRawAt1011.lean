import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1011at0 : checked cache 10 1 1 0 16 = true := by decide +kernel
theorem line1011at16 : checked cache 10 1 1 16 16 = true := by decide +kernel
theorem line1011at32 : checked cache 10 1 1 32 16 = true := by decide +kernel
theorem line1011at48 : checked cache 10 1 1 48 16 = true := by decide +kernel
theorem line1011at64 : checked cache 10 1 1 64 16 = true := by decide +kernel
theorem line1011at80 : checked cache 10 1 1 80 16 = true := by decide +kernel
theorem line1011at96 : checked cache 10 1 1 96 16 = true := by decide +kernel
theorem line1011at112 : checked cache 10 1 1 112 16 = true := by decide +kernel
theorem line1011at128 : checked cache 10 1 1 128 16 = true := by decide +kernel
theorem line1011at144 : checked cache 10 1 1 144 16 = true := by decide +kernel
theorem line1011at160 : checked cache 10 1 1 160 16 = true := by decide +kernel
theorem line1011at176 : checked cache 10 1 1 176 16 = true := by decide +kernel
theorem line1011at192 : checked cache 10 1 1 192 16 = true := by decide +kernel
theorem line1011at208 : checked cache 10 1 1 208 16 = true := by decide +kernel
theorem line1011at224 : checked cache 10 1 1 224 16 = true := by decide +kernel
theorem line1011at240 : checked cache 10 1 1 240 16 = true := by decide +kernel
theorem line1011at256 : checked cache 10 1 1 256 16 = true := by decide +kernel
theorem line1011at272 : checked cache 10 1 1 272 16 = true := by decide +kernel
theorem line1011at288 : checked cache 10 1 1 288 16 = true := by decide +kernel
theorem line1011at304 : checked cache 10 1 1 304 12 = true := by decide +kernel

theorem safe1011 : Passed 10 1 1 :=
  pass_check (k:=316) (combine_check (x:=160) (y:=156) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1011at0 line1011at16) (combine_check (x:=16) (y:=32) line1011at32 (combine_check (x:=16) (y:=16) line1011at48 line1011at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1011at80 line1011at96) (combine_check (x:=16) (y:=32) line1011at112 (combine_check (x:=16) (y:=16) line1011at128 line1011at144)))) (combine_check (x:=80) (y:=76) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1011at160 line1011at176) (combine_check (x:=16) (y:=32) line1011at192 (combine_check (x:=16) (y:=16) line1011at208 line1011at224))) (combine_check (x:=32) (y:=44) (combine_check (x:=16) (y:=16) line1011at240 line1011at256) (combine_check (x:=16) (y:=28) line1011at272 (combine_check (x:=16) (y:=12) line1011at288 line1011at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1011
