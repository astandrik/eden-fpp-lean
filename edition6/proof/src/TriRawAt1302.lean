import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1302at0 : checked cache 13 0 2 0 16 = true := by decide +kernel
theorem line1302at16 : checked cache 13 0 2 16 16 = true := by decide +kernel
theorem line1302at32 : checked cache 13 0 2 32 16 = true := by decide +kernel
theorem line1302at48 : checked cache 13 0 2 48 16 = true := by decide +kernel
theorem line1302at64 : checked cache 13 0 2 64 16 = true := by decide +kernel
theorem line1302at80 : checked cache 13 0 2 80 16 = true := by decide +kernel
theorem line1302at96 : checked cache 13 0 2 96 16 = true := by decide +kernel
theorem line1302at112 : checked cache 13 0 2 112 16 = true := by decide +kernel
theorem line1302at128 : checked cache 13 0 2 128 16 = true := by decide +kernel
theorem line1302at144 : checked cache 13 0 2 144 16 = true := by decide +kernel
theorem line1302at160 : checked cache 13 0 2 160 16 = true := by decide +kernel
theorem line1302at176 : checked cache 13 0 2 176 16 = true := by decide +kernel
theorem line1302at192 : checked cache 13 0 2 192 16 = true := by decide +kernel
theorem line1302at208 : checked cache 13 0 2 208 16 = true := by decide +kernel
theorem line1302at224 : checked cache 13 0 2 224 16 = true := by decide +kernel
theorem line1302at240 : checked cache 13 0 2 240 16 = true := by decide +kernel
theorem line1302at256 : checked cache 13 0 2 256 16 = true := by decide +kernel
theorem line1302at272 : checked cache 13 0 2 272 16 = true := by decide +kernel
theorem line1302at288 : checked cache 13 0 2 288 16 = true := by decide +kernel
theorem line1302at304 : checked cache 13 0 2 304 16 = true := by decide +kernel
theorem line1302at320 : checked cache 13 0 2 320 8 = true := by decide +kernel

theorem safe1302 : Passed 13 0 2 :=
  pass_check (k:=328) (combine_check (x:=160) (y:=168) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1302at0 line1302at16) (combine_check (x:=16) (y:=32) line1302at32 (combine_check (x:=16) (y:=16) line1302at48 line1302at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1302at80 line1302at96) (combine_check (x:=16) (y:=32) line1302at112 (combine_check (x:=16) (y:=16) line1302at128 line1302at144)))) (combine_check (x:=80) (y:=88) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1302at160 line1302at176) (combine_check (x:=16) (y:=32) line1302at192 (combine_check (x:=16) (y:=16) line1302at208 line1302at224))) (combine_check (x:=48) (y:=40) (combine_check (x:=16) (y:=32) line1302at240 (combine_check (x:=16) (y:=16) line1302at256 line1302at272)) (combine_check (x:=16) (y:=24) line1302at288 (combine_check (x:=16) (y:=8) line1302at304 line1302at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1302
