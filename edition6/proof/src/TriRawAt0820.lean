import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0820at0 : checked cache 8 2 0 0 16 = true := by decide +kernel
theorem line0820at16 : checked cache 8 2 0 16 16 = true := by decide +kernel
theorem line0820at32 : checked cache 8 2 0 32 16 = true := by decide +kernel
theorem line0820at48 : checked cache 8 2 0 48 16 = true := by decide +kernel
theorem line0820at64 : checked cache 8 2 0 64 16 = true := by decide +kernel
theorem line0820at80 : checked cache 8 2 0 80 16 = true := by decide +kernel
theorem line0820at96 : checked cache 8 2 0 96 16 = true := by decide +kernel
theorem line0820at112 : checked cache 8 2 0 112 16 = true := by decide +kernel
theorem line0820at128 : checked cache 8 2 0 128 16 = true := by decide +kernel
theorem line0820at144 : checked cache 8 2 0 144 16 = true := by decide +kernel
theorem line0820at160 : checked cache 8 2 0 160 16 = true := by decide +kernel
theorem line0820at176 : checked cache 8 2 0 176 16 = true := by decide +kernel
theorem line0820at192 : checked cache 8 2 0 192 16 = true := by decide +kernel
theorem line0820at208 : checked cache 8 2 0 208 16 = true := by decide +kernel
theorem line0820at224 : checked cache 8 2 0 224 16 = true := by decide +kernel
theorem line0820at240 : checked cache 8 2 0 240 16 = true := by decide +kernel
theorem line0820at256 : checked cache 8 2 0 256 16 = true := by decide +kernel
theorem line0820at272 : checked cache 8 2 0 272 16 = true := by decide +kernel
theorem line0820at288 : checked cache 8 2 0 288 16 = true := by decide +kernel
theorem line0820at304 : checked cache 8 2 0 304 4 = true := by decide +kernel

theorem safe0820 : Passed 8 2 0 :=
  pass_check (k:=308) (combine_check (x:=160) (y:=148) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0820at0 line0820at16) (combine_check (x:=16) (y:=32) line0820at32 (combine_check (x:=16) (y:=16) line0820at48 line0820at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0820at80 line0820at96) (combine_check (x:=16) (y:=32) line0820at112 (combine_check (x:=16) (y:=16) line0820at128 line0820at144)))) (combine_check (x:=80) (y:=68) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0820at160 line0820at176) (combine_check (x:=16) (y:=32) line0820at192 (combine_check (x:=16) (y:=16) line0820at208 line0820at224))) (combine_check (x:=32) (y:=36) (combine_check (x:=16) (y:=16) line0820at240 line0820at256) (combine_check (x:=16) (y:=20) line0820at272 (combine_check (x:=16) (y:=4) line0820at288 line0820at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0820
