import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0811at0 : checked cache 8 1 1 0 16 = true := by decide +kernel
theorem line0811at16 : checked cache 8 1 1 16 16 = true := by decide +kernel
theorem line0811at32 : checked cache 8 1 1 32 16 = true := by decide +kernel
theorem line0811at48 : checked cache 8 1 1 48 16 = true := by decide +kernel
theorem line0811at64 : checked cache 8 1 1 64 16 = true := by decide +kernel
theorem line0811at80 : checked cache 8 1 1 80 16 = true := by decide +kernel
theorem line0811at96 : checked cache 8 1 1 96 16 = true := by decide +kernel
theorem line0811at112 : checked cache 8 1 1 112 16 = true := by decide +kernel
theorem line0811at128 : checked cache 8 1 1 128 16 = true := by decide +kernel
theorem line0811at144 : checked cache 8 1 1 144 16 = true := by decide +kernel
theorem line0811at160 : checked cache 8 1 1 160 16 = true := by decide +kernel
theorem line0811at176 : checked cache 8 1 1 176 16 = true := by decide +kernel
theorem line0811at192 : checked cache 8 1 1 192 16 = true := by decide +kernel
theorem line0811at208 : checked cache 8 1 1 208 16 = true := by decide +kernel
theorem line0811at224 : checked cache 8 1 1 224 16 = true := by decide +kernel
theorem line0811at240 : checked cache 8 1 1 240 16 = true := by decide +kernel
theorem line0811at256 : checked cache 8 1 1 256 16 = true := by decide +kernel
theorem line0811at272 : checked cache 8 1 1 272 16 = true := by decide +kernel
theorem line0811at288 : checked cache 8 1 1 288 16 = true := by decide +kernel
theorem line0811at304 : checked cache 8 1 1 304 4 = true := by decide +kernel

theorem safe0811 : Passed 8 1 1 :=
  pass_check (k:=308) (combine_check (x:=160) (y:=148) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0811at0 line0811at16) (combine_check (x:=16) (y:=32) line0811at32 (combine_check (x:=16) (y:=16) line0811at48 line0811at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0811at80 line0811at96) (combine_check (x:=16) (y:=32) line0811at112 (combine_check (x:=16) (y:=16) line0811at128 line0811at144)))) (combine_check (x:=80) (y:=68) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0811at160 line0811at176) (combine_check (x:=16) (y:=32) line0811at192 (combine_check (x:=16) (y:=16) line0811at208 line0811at224))) (combine_check (x:=32) (y:=36) (combine_check (x:=16) (y:=16) line0811at240 line0811at256) (combine_check (x:=16) (y:=20) line0811at272 (combine_check (x:=16) (y:=4) line0811at288 line0811at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0811
