import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1112at0 : checked cache 11 1 2 0 16 = true := by decide +kernel
theorem line1112at16 : checked cache 11 1 2 16 16 = true := by decide +kernel
theorem line1112at32 : checked cache 11 1 2 32 16 = true := by decide +kernel
theorem line1112at48 : checked cache 11 1 2 48 16 = true := by decide +kernel
theorem line1112at64 : checked cache 11 1 2 64 16 = true := by decide +kernel
theorem line1112at80 : checked cache 11 1 2 80 16 = true := by decide +kernel
theorem line1112at96 : checked cache 11 1 2 96 16 = true := by decide +kernel
theorem line1112at112 : checked cache 11 1 2 112 16 = true := by decide +kernel
theorem line1112at128 : checked cache 11 1 2 128 16 = true := by decide +kernel
theorem line1112at144 : checked cache 11 1 2 144 16 = true := by decide +kernel
theorem line1112at160 : checked cache 11 1 2 160 16 = true := by decide +kernel
theorem line1112at176 : checked cache 11 1 2 176 16 = true := by decide +kernel
theorem line1112at192 : checked cache 11 1 2 192 16 = true := by decide +kernel
theorem line1112at208 : checked cache 11 1 2 208 16 = true := by decide +kernel
theorem line1112at224 : checked cache 11 1 2 224 16 = true := by decide +kernel
theorem line1112at240 : checked cache 11 1 2 240 16 = true := by decide +kernel
theorem line1112at256 : checked cache 11 1 2 256 16 = true := by decide +kernel
theorem line1112at272 : checked cache 11 1 2 272 16 = true := by decide +kernel
theorem line1112at288 : checked cache 11 1 2 288 16 = true := by decide +kernel
theorem line1112at304 : checked cache 11 1 2 304 16 = true := by decide +kernel

theorem safe1112 : Passed 11 1 2 :=
  pass_check (k:=320) (combine_check (x:=160) (y:=160) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1112at0 line1112at16) (combine_check (x:=16) (y:=32) line1112at32 (combine_check (x:=16) (y:=16) line1112at48 line1112at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1112at80 line1112at96) (combine_check (x:=16) (y:=32) line1112at112 (combine_check (x:=16) (y:=16) line1112at128 line1112at144)))) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1112at160 line1112at176) (combine_check (x:=16) (y:=32) line1112at192 (combine_check (x:=16) (y:=16) line1112at208 line1112at224))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1112at240 line1112at256) (combine_check (x:=16) (y:=32) line1112at272 (combine_check (x:=16) (y:=16) line1112at288 line1112at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1112
