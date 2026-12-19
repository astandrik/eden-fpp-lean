import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1202at0 : checked cache 12 0 2 0 16 = true := by decide +kernel
theorem line1202at16 : checked cache 12 0 2 16 16 = true := by decide +kernel
theorem line1202at32 : checked cache 12 0 2 32 16 = true := by decide +kernel
theorem line1202at48 : checked cache 12 0 2 48 16 = true := by decide +kernel
theorem line1202at64 : checked cache 12 0 2 64 16 = true := by decide +kernel
theorem line1202at80 : checked cache 12 0 2 80 16 = true := by decide +kernel
theorem line1202at96 : checked cache 12 0 2 96 16 = true := by decide +kernel
theorem line1202at112 : checked cache 12 0 2 112 16 = true := by decide +kernel
theorem line1202at128 : checked cache 12 0 2 128 16 = true := by decide +kernel
theorem line1202at144 : checked cache 12 0 2 144 16 = true := by decide +kernel
theorem line1202at160 : checked cache 12 0 2 160 16 = true := by decide +kernel
theorem line1202at176 : checked cache 12 0 2 176 16 = true := by decide +kernel
theorem line1202at192 : checked cache 12 0 2 192 16 = true := by decide +kernel
theorem line1202at208 : checked cache 12 0 2 208 16 = true := by decide +kernel
theorem line1202at224 : checked cache 12 0 2 224 16 = true := by decide +kernel
theorem line1202at240 : checked cache 12 0 2 240 16 = true := by decide +kernel
theorem line1202at256 : checked cache 12 0 2 256 16 = true := by decide +kernel
theorem line1202at272 : checked cache 12 0 2 272 16 = true := by decide +kernel
theorem line1202at288 : checked cache 12 0 2 288 16 = true := by decide +kernel
theorem line1202at304 : checked cache 12 0 2 304 16 = true := by decide +kernel
theorem line1202at320 : checked cache 12 0 2 320 4 = true := by decide +kernel

theorem safe1202 : Passed 12 0 2 :=
  pass_check (k:=324) (combine_check (x:=160) (y:=164) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1202at0 line1202at16) (combine_check (x:=16) (y:=32) line1202at32 (combine_check (x:=16) (y:=16) line1202at48 line1202at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1202at80 line1202at96) (combine_check (x:=16) (y:=32) line1202at112 (combine_check (x:=16) (y:=16) line1202at128 line1202at144)))) (combine_check (x:=80) (y:=84) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1202at160 line1202at176) (combine_check (x:=16) (y:=32) line1202at192 (combine_check (x:=16) (y:=16) line1202at208 line1202at224))) (combine_check (x:=48) (y:=36) (combine_check (x:=16) (y:=32) line1202at240 (combine_check (x:=16) (y:=16) line1202at256 line1202at272)) (combine_check (x:=16) (y:=20) line1202at288 (combine_check (x:=16) (y:=4) line1202at304 line1202at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1202
