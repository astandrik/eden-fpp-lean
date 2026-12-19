import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0822at0 : checked cache 8 2 2 0 16 = true := by decide +kernel
theorem line0822at16 : checked cache 8 2 2 16 16 = true := by decide +kernel
theorem line0822at32 : checked cache 8 2 2 32 16 = true := by decide +kernel
theorem line0822at48 : checked cache 8 2 2 48 16 = true := by decide +kernel
theorem line0822at64 : checked cache 8 2 2 64 16 = true := by decide +kernel
theorem line0822at80 : checked cache 8 2 2 80 16 = true := by decide +kernel
theorem line0822at96 : checked cache 8 2 2 96 16 = true := by decide +kernel
theorem line0822at112 : checked cache 8 2 2 112 16 = true := by decide +kernel
theorem line0822at128 : checked cache 8 2 2 128 16 = true := by decide +kernel
theorem line0822at144 : checked cache 8 2 2 144 16 = true := by decide +kernel
theorem line0822at160 : checked cache 8 2 2 160 16 = true := by decide +kernel
theorem line0822at176 : checked cache 8 2 2 176 16 = true := by decide +kernel
theorem line0822at192 : checked cache 8 2 2 192 16 = true := by decide +kernel
theorem line0822at208 : checked cache 8 2 2 208 16 = true := by decide +kernel
theorem line0822at224 : checked cache 8 2 2 224 16 = true := by decide +kernel
theorem line0822at240 : checked cache 8 2 2 240 16 = true := by decide +kernel
theorem line0822at256 : checked cache 8 2 2 256 16 = true := by decide +kernel
theorem line0822at272 : checked cache 8 2 2 272 16 = true := by decide +kernel
theorem line0822at288 : checked cache 8 2 2 288 16 = true := by decide +kernel
theorem line0822at304 : checked cache 8 2 2 304 4 = true := by decide +kernel

theorem safe0822 : Passed 8 2 2 :=
  pass_check (k:=308) (combine_check (x:=160) (y:=148) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0822at0 line0822at16) (combine_check (x:=16) (y:=32) line0822at32 (combine_check (x:=16) (y:=16) line0822at48 line0822at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0822at80 line0822at96) (combine_check (x:=16) (y:=32) line0822at112 (combine_check (x:=16) (y:=16) line0822at128 line0822at144)))) (combine_check (x:=80) (y:=68) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0822at160 line0822at176) (combine_check (x:=16) (y:=32) line0822at192 (combine_check (x:=16) (y:=16) line0822at208 line0822at224))) (combine_check (x:=32) (y:=36) (combine_check (x:=16) (y:=16) line0822at240 line0822at256) (combine_check (x:=16) (y:=20) line0822at272 (combine_check (x:=16) (y:=4) line0822at288 line0822at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0822
