import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1002at0 : checked cache 10 0 2 0 16 = true := by decide +kernel
theorem line1002at16 : checked cache 10 0 2 16 16 = true := by decide +kernel
theorem line1002at32 : checked cache 10 0 2 32 16 = true := by decide +kernel
theorem line1002at48 : checked cache 10 0 2 48 16 = true := by decide +kernel
theorem line1002at64 : checked cache 10 0 2 64 16 = true := by decide +kernel
theorem line1002at80 : checked cache 10 0 2 80 16 = true := by decide +kernel
theorem line1002at96 : checked cache 10 0 2 96 16 = true := by decide +kernel
theorem line1002at112 : checked cache 10 0 2 112 16 = true := by decide +kernel
theorem line1002at128 : checked cache 10 0 2 128 16 = true := by decide +kernel
theorem line1002at144 : checked cache 10 0 2 144 16 = true := by decide +kernel
theorem line1002at160 : checked cache 10 0 2 160 16 = true := by decide +kernel
theorem line1002at176 : checked cache 10 0 2 176 16 = true := by decide +kernel
theorem line1002at192 : checked cache 10 0 2 192 16 = true := by decide +kernel
theorem line1002at208 : checked cache 10 0 2 208 16 = true := by decide +kernel
theorem line1002at224 : checked cache 10 0 2 224 16 = true := by decide +kernel
theorem line1002at240 : checked cache 10 0 2 240 16 = true := by decide +kernel
theorem line1002at256 : checked cache 10 0 2 256 16 = true := by decide +kernel
theorem line1002at272 : checked cache 10 0 2 272 16 = true := by decide +kernel
theorem line1002at288 : checked cache 10 0 2 288 16 = true := by decide +kernel
theorem line1002at304 : checked cache 10 0 2 304 12 = true := by decide +kernel

theorem safe1002 : Passed 10 0 2 :=
  pass_check (k:=316) (combine_check (x:=160) (y:=156) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1002at0 line1002at16) (combine_check (x:=16) (y:=32) line1002at32 (combine_check (x:=16) (y:=16) line1002at48 line1002at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1002at80 line1002at96) (combine_check (x:=16) (y:=32) line1002at112 (combine_check (x:=16) (y:=16) line1002at128 line1002at144)))) (combine_check (x:=80) (y:=76) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1002at160 line1002at176) (combine_check (x:=16) (y:=32) line1002at192 (combine_check (x:=16) (y:=16) line1002at208 line1002at224))) (combine_check (x:=32) (y:=44) (combine_check (x:=16) (y:=16) line1002at240 line1002at256) (combine_check (x:=16) (y:=28) line1002at272 (combine_check (x:=16) (y:=12) line1002at288 line1002at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1002
