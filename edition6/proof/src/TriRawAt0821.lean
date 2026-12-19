import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0821at0 : checked cache 8 2 1 0 16 = true := by decide +kernel
theorem line0821at16 : checked cache 8 2 1 16 16 = true := by decide +kernel
theorem line0821at32 : checked cache 8 2 1 32 16 = true := by decide +kernel
theorem line0821at48 : checked cache 8 2 1 48 16 = true := by decide +kernel
theorem line0821at64 : checked cache 8 2 1 64 16 = true := by decide +kernel
theorem line0821at80 : checked cache 8 2 1 80 16 = true := by decide +kernel
theorem line0821at96 : checked cache 8 2 1 96 16 = true := by decide +kernel
theorem line0821at112 : checked cache 8 2 1 112 16 = true := by decide +kernel
theorem line0821at128 : checked cache 8 2 1 128 16 = true := by decide +kernel
theorem line0821at144 : checked cache 8 2 1 144 16 = true := by decide +kernel
theorem line0821at160 : checked cache 8 2 1 160 16 = true := by decide +kernel
theorem line0821at176 : checked cache 8 2 1 176 16 = true := by decide +kernel
theorem line0821at192 : checked cache 8 2 1 192 16 = true := by decide +kernel
theorem line0821at208 : checked cache 8 2 1 208 16 = true := by decide +kernel
theorem line0821at224 : checked cache 8 2 1 224 16 = true := by decide +kernel
theorem line0821at240 : checked cache 8 2 1 240 16 = true := by decide +kernel
theorem line0821at256 : checked cache 8 2 1 256 16 = true := by decide +kernel
theorem line0821at272 : checked cache 8 2 1 272 16 = true := by decide +kernel
theorem line0821at288 : checked cache 8 2 1 288 16 = true := by decide +kernel
theorem line0821at304 : checked cache 8 2 1 304 4 = true := by decide +kernel

theorem safe0821 : Passed 8 2 1 :=
  pass_check (k:=308) (combine_check (x:=160) (y:=148) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0821at0 line0821at16) (combine_check (x:=16) (y:=32) line0821at32 (combine_check (x:=16) (y:=16) line0821at48 line0821at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0821at80 line0821at96) (combine_check (x:=16) (y:=32) line0821at112 (combine_check (x:=16) (y:=16) line0821at128 line0821at144)))) (combine_check (x:=80) (y:=68) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0821at160 line0821at176) (combine_check (x:=16) (y:=32) line0821at192 (combine_check (x:=16) (y:=16) line0821at208 line0821at224))) (combine_check (x:=32) (y:=36) (combine_check (x:=16) (y:=16) line0821at240 line0821at256) (combine_check (x:=16) (y:=20) line0821at272 (combine_check (x:=16) (y:=4) line0821at288 line0821at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0821
