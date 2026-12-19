import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1212at0 : checked cache 12 1 2 0 16 = true := by decide +kernel
theorem line1212at16 : checked cache 12 1 2 16 16 = true := by decide +kernel
theorem line1212at32 : checked cache 12 1 2 32 16 = true := by decide +kernel
theorem line1212at48 : checked cache 12 1 2 48 16 = true := by decide +kernel
theorem line1212at64 : checked cache 12 1 2 64 16 = true := by decide +kernel
theorem line1212at80 : checked cache 12 1 2 80 16 = true := by decide +kernel
theorem line1212at96 : checked cache 12 1 2 96 16 = true := by decide +kernel
theorem line1212at112 : checked cache 12 1 2 112 16 = true := by decide +kernel
theorem line1212at128 : checked cache 12 1 2 128 16 = true := by decide +kernel
theorem line1212at144 : checked cache 12 1 2 144 16 = true := by decide +kernel
theorem line1212at160 : checked cache 12 1 2 160 16 = true := by decide +kernel
theorem line1212at176 : checked cache 12 1 2 176 16 = true := by decide +kernel
theorem line1212at192 : checked cache 12 1 2 192 16 = true := by decide +kernel
theorem line1212at208 : checked cache 12 1 2 208 16 = true := by decide +kernel
theorem line1212at224 : checked cache 12 1 2 224 16 = true := by decide +kernel
theorem line1212at240 : checked cache 12 1 2 240 16 = true := by decide +kernel
theorem line1212at256 : checked cache 12 1 2 256 16 = true := by decide +kernel
theorem line1212at272 : checked cache 12 1 2 272 16 = true := by decide +kernel
theorem line1212at288 : checked cache 12 1 2 288 16 = true := by decide +kernel
theorem line1212at304 : checked cache 12 1 2 304 16 = true := by decide +kernel
theorem line1212at320 : checked cache 12 1 2 320 4 = true := by decide +kernel

theorem safe1212 : Passed 12 1 2 :=
  pass_check (k:=324) (combine_check (x:=160) (y:=164) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1212at0 line1212at16) (combine_check (x:=16) (y:=32) line1212at32 (combine_check (x:=16) (y:=16) line1212at48 line1212at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1212at80 line1212at96) (combine_check (x:=16) (y:=32) line1212at112 (combine_check (x:=16) (y:=16) line1212at128 line1212at144)))) (combine_check (x:=80) (y:=84) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1212at160 line1212at176) (combine_check (x:=16) (y:=32) line1212at192 (combine_check (x:=16) (y:=16) line1212at208 line1212at224))) (combine_check (x:=48) (y:=36) (combine_check (x:=16) (y:=32) line1212at240 (combine_check (x:=16) (y:=16) line1212at256 line1212at272)) (combine_check (x:=16) (y:=20) line1212at288 (combine_check (x:=16) (y:=4) line1212at304 line1212at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1212
