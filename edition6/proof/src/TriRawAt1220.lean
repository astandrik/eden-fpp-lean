import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1220at0 : checked cache 12 2 0 0 16 = true := by decide +kernel
theorem line1220at16 : checked cache 12 2 0 16 16 = true := by decide +kernel
theorem line1220at32 : checked cache 12 2 0 32 16 = true := by decide +kernel
theorem line1220at48 : checked cache 12 2 0 48 16 = true := by decide +kernel
theorem line1220at64 : checked cache 12 2 0 64 16 = true := by decide +kernel
theorem line1220at80 : checked cache 12 2 0 80 16 = true := by decide +kernel
theorem line1220at96 : checked cache 12 2 0 96 16 = true := by decide +kernel
theorem line1220at112 : checked cache 12 2 0 112 16 = true := by decide +kernel
theorem line1220at128 : checked cache 12 2 0 128 16 = true := by decide +kernel
theorem line1220at144 : checked cache 12 2 0 144 16 = true := by decide +kernel
theorem line1220at160 : checked cache 12 2 0 160 16 = true := by decide +kernel
theorem line1220at176 : checked cache 12 2 0 176 16 = true := by decide +kernel
theorem line1220at192 : checked cache 12 2 0 192 16 = true := by decide +kernel
theorem line1220at208 : checked cache 12 2 0 208 16 = true := by decide +kernel
theorem line1220at224 : checked cache 12 2 0 224 16 = true := by decide +kernel
theorem line1220at240 : checked cache 12 2 0 240 16 = true := by decide +kernel
theorem line1220at256 : checked cache 12 2 0 256 16 = true := by decide +kernel
theorem line1220at272 : checked cache 12 2 0 272 16 = true := by decide +kernel
theorem line1220at288 : checked cache 12 2 0 288 16 = true := by decide +kernel
theorem line1220at304 : checked cache 12 2 0 304 16 = true := by decide +kernel
theorem line1220at320 : checked cache 12 2 0 320 4 = true := by decide +kernel

theorem safe1220 : Passed 12 2 0 :=
  pass_check (k:=324) (combine_check (x:=160) (y:=164) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1220at0 line1220at16) (combine_check (x:=16) (y:=32) line1220at32 (combine_check (x:=16) (y:=16) line1220at48 line1220at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1220at80 line1220at96) (combine_check (x:=16) (y:=32) line1220at112 (combine_check (x:=16) (y:=16) line1220at128 line1220at144)))) (combine_check (x:=80) (y:=84) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1220at160 line1220at176) (combine_check (x:=16) (y:=32) line1220at192 (combine_check (x:=16) (y:=16) line1220at208 line1220at224))) (combine_check (x:=48) (y:=36) (combine_check (x:=16) (y:=32) line1220at240 (combine_check (x:=16) (y:=16) line1220at256 line1220at272)) (combine_check (x:=16) (y:=20) line1220at288 (combine_check (x:=16) (y:=4) line1220at304 line1220at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1220
