import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1001at0 : checked cache 10 0 1 0 16 = true := by decide +kernel
theorem line1001at16 : checked cache 10 0 1 16 16 = true := by decide +kernel
theorem line1001at32 : checked cache 10 0 1 32 16 = true := by decide +kernel
theorem line1001at48 : checked cache 10 0 1 48 16 = true := by decide +kernel
theorem line1001at64 : checked cache 10 0 1 64 16 = true := by decide +kernel
theorem line1001at80 : checked cache 10 0 1 80 16 = true := by decide +kernel
theorem line1001at96 : checked cache 10 0 1 96 16 = true := by decide +kernel
theorem line1001at112 : checked cache 10 0 1 112 16 = true := by decide +kernel
theorem line1001at128 : checked cache 10 0 1 128 16 = true := by decide +kernel
theorem line1001at144 : checked cache 10 0 1 144 16 = true := by decide +kernel
theorem line1001at160 : checked cache 10 0 1 160 16 = true := by decide +kernel
theorem line1001at176 : checked cache 10 0 1 176 16 = true := by decide +kernel
theorem line1001at192 : checked cache 10 0 1 192 16 = true := by decide +kernel
theorem line1001at208 : checked cache 10 0 1 208 16 = true := by decide +kernel
theorem line1001at224 : checked cache 10 0 1 224 16 = true := by decide +kernel
theorem line1001at240 : checked cache 10 0 1 240 16 = true := by decide +kernel
theorem line1001at256 : checked cache 10 0 1 256 16 = true := by decide +kernel
theorem line1001at272 : checked cache 10 0 1 272 16 = true := by decide +kernel
theorem line1001at288 : checked cache 10 0 1 288 16 = true := by decide +kernel
theorem line1001at304 : checked cache 10 0 1 304 12 = true := by decide +kernel

theorem safe1001 : Passed 10 0 1 :=
  pass_check (k:=316) (combine_check (x:=160) (y:=156) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1001at0 line1001at16) (combine_check (x:=16) (y:=32) line1001at32 (combine_check (x:=16) (y:=16) line1001at48 line1001at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1001at80 line1001at96) (combine_check (x:=16) (y:=32) line1001at112 (combine_check (x:=16) (y:=16) line1001at128 line1001at144)))) (combine_check (x:=80) (y:=76) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1001at160 line1001at176) (combine_check (x:=16) (y:=32) line1001at192 (combine_check (x:=16) (y:=16) line1001at208 line1001at224))) (combine_check (x:=32) (y:=44) (combine_check (x:=16) (y:=16) line1001at240 line1001at256) (combine_check (x:=16) (y:=28) line1001at272 (combine_check (x:=16) (y:=12) line1001at288 line1001at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1001
