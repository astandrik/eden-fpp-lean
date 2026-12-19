import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1222at0 : checked cache 12 2 2 0 16 = true := by decide +kernel
theorem line1222at16 : checked cache 12 2 2 16 16 = true := by decide +kernel
theorem line1222at32 : checked cache 12 2 2 32 16 = true := by decide +kernel
theorem line1222at48 : checked cache 12 2 2 48 16 = true := by decide +kernel
theorem line1222at64 : checked cache 12 2 2 64 16 = true := by decide +kernel
theorem line1222at80 : checked cache 12 2 2 80 16 = true := by decide +kernel
theorem line1222at96 : checked cache 12 2 2 96 16 = true := by decide +kernel
theorem line1222at112 : checked cache 12 2 2 112 16 = true := by decide +kernel
theorem line1222at128 : checked cache 12 2 2 128 16 = true := by decide +kernel
theorem line1222at144 : checked cache 12 2 2 144 16 = true := by decide +kernel
theorem line1222at160 : checked cache 12 2 2 160 16 = true := by decide +kernel
theorem line1222at176 : checked cache 12 2 2 176 16 = true := by decide +kernel
theorem line1222at192 : checked cache 12 2 2 192 16 = true := by decide +kernel
theorem line1222at208 : checked cache 12 2 2 208 16 = true := by decide +kernel
theorem line1222at224 : checked cache 12 2 2 224 16 = true := by decide +kernel
theorem line1222at240 : checked cache 12 2 2 240 16 = true := by decide +kernel
theorem line1222at256 : checked cache 12 2 2 256 16 = true := by decide +kernel
theorem line1222at272 : checked cache 12 2 2 272 16 = true := by decide +kernel
theorem line1222at288 : checked cache 12 2 2 288 16 = true := by decide +kernel
theorem line1222at304 : checked cache 12 2 2 304 16 = true := by decide +kernel
theorem line1222at320 : checked cache 12 2 2 320 4 = true := by decide +kernel

theorem safe1222 : Passed 12 2 2 :=
  pass_check (k:=324) (combine_check (x:=160) (y:=164) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1222at0 line1222at16) (combine_check (x:=16) (y:=32) line1222at32 (combine_check (x:=16) (y:=16) line1222at48 line1222at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1222at80 line1222at96) (combine_check (x:=16) (y:=32) line1222at112 (combine_check (x:=16) (y:=16) line1222at128 line1222at144)))) (combine_check (x:=80) (y:=84) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1222at160 line1222at176) (combine_check (x:=16) (y:=32) line1222at192 (combine_check (x:=16) (y:=16) line1222at208 line1222at224))) (combine_check (x:=48) (y:=36) (combine_check (x:=16) (y:=32) line1222at240 (combine_check (x:=16) (y:=16) line1222at256 line1222at272)) (combine_check (x:=16) (y:=20) line1222at288 (combine_check (x:=16) (y:=4) line1222at304 line1222at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1222
