import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1000at0 : checked cache 10 0 0 0 16 = true := by decide +kernel
theorem line1000at16 : checked cache 10 0 0 16 16 = true := by decide +kernel
theorem line1000at32 : checked cache 10 0 0 32 16 = true := by decide +kernel
theorem line1000at48 : checked cache 10 0 0 48 16 = true := by decide +kernel
theorem line1000at64 : checked cache 10 0 0 64 16 = true := by decide +kernel
theorem line1000at80 : checked cache 10 0 0 80 16 = true := by decide +kernel
theorem line1000at96 : checked cache 10 0 0 96 16 = true := by decide +kernel
theorem line1000at112 : checked cache 10 0 0 112 16 = true := by decide +kernel
theorem line1000at128 : checked cache 10 0 0 128 16 = true := by decide +kernel
theorem line1000at144 : checked cache 10 0 0 144 16 = true := by decide +kernel
theorem line1000at160 : checked cache 10 0 0 160 16 = true := by decide +kernel
theorem line1000at176 : checked cache 10 0 0 176 16 = true := by decide +kernel
theorem line1000at192 : checked cache 10 0 0 192 16 = true := by decide +kernel
theorem line1000at208 : checked cache 10 0 0 208 16 = true := by decide +kernel
theorem line1000at224 : checked cache 10 0 0 224 16 = true := by decide +kernel
theorem line1000at240 : checked cache 10 0 0 240 16 = true := by decide +kernel
theorem line1000at256 : checked cache 10 0 0 256 16 = true := by decide +kernel
theorem line1000at272 : checked cache 10 0 0 272 16 = true := by decide +kernel
theorem line1000at288 : checked cache 10 0 0 288 16 = true := by decide +kernel
theorem line1000at304 : checked cache 10 0 0 304 12 = true := by decide +kernel

theorem safe1000 : Passed 10 0 0 :=
  pass_check (k:=316) (combine_check (x:=160) (y:=156) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1000at0 line1000at16) (combine_check (x:=16) (y:=32) line1000at32 (combine_check (x:=16) (y:=16) line1000at48 line1000at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1000at80 line1000at96) (combine_check (x:=16) (y:=32) line1000at112 (combine_check (x:=16) (y:=16) line1000at128 line1000at144)))) (combine_check (x:=80) (y:=76) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1000at160 line1000at176) (combine_check (x:=16) (y:=32) line1000at192 (combine_check (x:=16) (y:=16) line1000at208 line1000at224))) (combine_check (x:=32) (y:=44) (combine_check (x:=16) (y:=16) line1000at240 line1000at256) (combine_check (x:=16) (y:=28) line1000at272 (combine_check (x:=16) (y:=12) line1000at288 line1000at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1000
