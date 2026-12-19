import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1500at0 : checked cache 15 0 0 0 16 = true := by decide +kernel
theorem line1500at16 : checked cache 15 0 0 16 16 = true := by decide +kernel
theorem line1500at32 : checked cache 15 0 0 32 16 = true := by decide +kernel
theorem line1500at48 : checked cache 15 0 0 48 16 = true := by decide +kernel
theorem line1500at64 : checked cache 15 0 0 64 16 = true := by decide +kernel
theorem line1500at80 : checked cache 15 0 0 80 16 = true := by decide +kernel
theorem line1500at96 : checked cache 15 0 0 96 16 = true := by decide +kernel
theorem line1500at112 : checked cache 15 0 0 112 16 = true := by decide +kernel
theorem line1500at128 : checked cache 15 0 0 128 16 = true := by decide +kernel
theorem line1500at144 : checked cache 15 0 0 144 16 = true := by decide +kernel
theorem line1500at160 : checked cache 15 0 0 160 16 = true := by decide +kernel
theorem line1500at176 : checked cache 15 0 0 176 16 = true := by decide +kernel
theorem line1500at192 : checked cache 15 0 0 192 16 = true := by decide +kernel
theorem line1500at208 : checked cache 15 0 0 208 16 = true := by decide +kernel
theorem line1500at224 : checked cache 15 0 0 224 16 = true := by decide +kernel
theorem line1500at240 : checked cache 15 0 0 240 16 = true := by decide +kernel
theorem line1500at256 : checked cache 15 0 0 256 16 = true := by decide +kernel
theorem line1500at272 : checked cache 15 0 0 272 16 = true := by decide +kernel
theorem line1500at288 : checked cache 15 0 0 288 16 = true := by decide +kernel
theorem line1500at304 : checked cache 15 0 0 304 16 = true := by decide +kernel
theorem line1500at320 : checked cache 15 0 0 320 16 = true := by decide +kernel

theorem safe1500 : Passed 15 0 0 :=
  pass_check (k:=336) (combine_check (x:=160) (y:=176) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1500at0 line1500at16) (combine_check (x:=16) (y:=32) line1500at32 (combine_check (x:=16) (y:=16) line1500at48 line1500at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1500at80 line1500at96) (combine_check (x:=16) (y:=32) line1500at112 (combine_check (x:=16) (y:=16) line1500at128 line1500at144)))) (combine_check (x:=80) (y:=96) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1500at160 line1500at176) (combine_check (x:=16) (y:=32) line1500at192 (combine_check (x:=16) (y:=16) line1500at208 line1500at224))) (combine_check (x:=48) (y:=48) (combine_check (x:=16) (y:=32) line1500at240 (combine_check (x:=16) (y:=16) line1500at256 line1500at272)) (combine_check (x:=16) (y:=32) line1500at288 (combine_check (x:=16) (y:=16) line1500at304 line1500at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1500
