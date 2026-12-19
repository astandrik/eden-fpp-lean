import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0810at0 : checked cache 8 1 0 0 16 = true := by decide +kernel
theorem line0810at16 : checked cache 8 1 0 16 16 = true := by decide +kernel
theorem line0810at32 : checked cache 8 1 0 32 16 = true := by decide +kernel
theorem line0810at48 : checked cache 8 1 0 48 16 = true := by decide +kernel
theorem line0810at64 : checked cache 8 1 0 64 16 = true := by decide +kernel
theorem line0810at80 : checked cache 8 1 0 80 16 = true := by decide +kernel
theorem line0810at96 : checked cache 8 1 0 96 16 = true := by decide +kernel
theorem line0810at112 : checked cache 8 1 0 112 16 = true := by decide +kernel
theorem line0810at128 : checked cache 8 1 0 128 16 = true := by decide +kernel
theorem line0810at144 : checked cache 8 1 0 144 16 = true := by decide +kernel
theorem line0810at160 : checked cache 8 1 0 160 16 = true := by decide +kernel
theorem line0810at176 : checked cache 8 1 0 176 16 = true := by decide +kernel
theorem line0810at192 : checked cache 8 1 0 192 16 = true := by decide +kernel
theorem line0810at208 : checked cache 8 1 0 208 16 = true := by decide +kernel
theorem line0810at224 : checked cache 8 1 0 224 16 = true := by decide +kernel
theorem line0810at240 : checked cache 8 1 0 240 16 = true := by decide +kernel
theorem line0810at256 : checked cache 8 1 0 256 16 = true := by decide +kernel
theorem line0810at272 : checked cache 8 1 0 272 16 = true := by decide +kernel
theorem line0810at288 : checked cache 8 1 0 288 16 = true := by decide +kernel
theorem line0810at304 : checked cache 8 1 0 304 4 = true := by decide +kernel

theorem safe0810 : Passed 8 1 0 :=
  pass_check (k:=308) (combine_check (x:=160) (y:=148) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0810at0 line0810at16) (combine_check (x:=16) (y:=32) line0810at32 (combine_check (x:=16) (y:=16) line0810at48 line0810at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0810at80 line0810at96) (combine_check (x:=16) (y:=32) line0810at112 (combine_check (x:=16) (y:=16) line0810at128 line0810at144)))) (combine_check (x:=80) (y:=68) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0810at160 line0810at176) (combine_check (x:=16) (y:=32) line0810at192 (combine_check (x:=16) (y:=16) line0810at208 line0810at224))) (combine_check (x:=32) (y:=36) (combine_check (x:=16) (y:=16) line0810at240 line0810at256) (combine_check (x:=16) (y:=20) line0810at272 (combine_check (x:=16) (y:=4) line0810at288 line0810at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0810
