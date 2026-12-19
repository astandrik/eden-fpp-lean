import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1221at0 : checked cache 12 2 1 0 16 = true := by decide +kernel
theorem line1221at16 : checked cache 12 2 1 16 16 = true := by decide +kernel
theorem line1221at32 : checked cache 12 2 1 32 16 = true := by decide +kernel
theorem line1221at48 : checked cache 12 2 1 48 16 = true := by decide +kernel
theorem line1221at64 : checked cache 12 2 1 64 16 = true := by decide +kernel
theorem line1221at80 : checked cache 12 2 1 80 16 = true := by decide +kernel
theorem line1221at96 : checked cache 12 2 1 96 16 = true := by decide +kernel
theorem line1221at112 : checked cache 12 2 1 112 16 = true := by decide +kernel
theorem line1221at128 : checked cache 12 2 1 128 16 = true := by decide +kernel
theorem line1221at144 : checked cache 12 2 1 144 16 = true := by decide +kernel
theorem line1221at160 : checked cache 12 2 1 160 16 = true := by decide +kernel
theorem line1221at176 : checked cache 12 2 1 176 16 = true := by decide +kernel
theorem line1221at192 : checked cache 12 2 1 192 16 = true := by decide +kernel
theorem line1221at208 : checked cache 12 2 1 208 16 = true := by decide +kernel
theorem line1221at224 : checked cache 12 2 1 224 16 = true := by decide +kernel
theorem line1221at240 : checked cache 12 2 1 240 16 = true := by decide +kernel
theorem line1221at256 : checked cache 12 2 1 256 16 = true := by decide +kernel
theorem line1221at272 : checked cache 12 2 1 272 16 = true := by decide +kernel
theorem line1221at288 : checked cache 12 2 1 288 16 = true := by decide +kernel
theorem line1221at304 : checked cache 12 2 1 304 16 = true := by decide +kernel
theorem line1221at320 : checked cache 12 2 1 320 4 = true := by decide +kernel

theorem safe1221 : Passed 12 2 1 :=
  pass_check (k:=324) (combine_check (x:=160) (y:=164) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1221at0 line1221at16) (combine_check (x:=16) (y:=32) line1221at32 (combine_check (x:=16) (y:=16) line1221at48 line1221at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1221at80 line1221at96) (combine_check (x:=16) (y:=32) line1221at112 (combine_check (x:=16) (y:=16) line1221at128 line1221at144)))) (combine_check (x:=80) (y:=84) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1221at160 line1221at176) (combine_check (x:=16) (y:=32) line1221at192 (combine_check (x:=16) (y:=16) line1221at208 line1221at224))) (combine_check (x:=48) (y:=36) (combine_check (x:=16) (y:=32) line1221at240 (combine_check (x:=16) (y:=16) line1221at256 line1221at272)) (combine_check (x:=16) (y:=20) line1221at288 (combine_check (x:=16) (y:=4) line1221at304 line1221at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1221
