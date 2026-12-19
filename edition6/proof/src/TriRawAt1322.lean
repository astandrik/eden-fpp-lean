import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1322at0 : checked cache 13 2 2 0 16 = true := by decide +kernel
theorem line1322at16 : checked cache 13 2 2 16 16 = true := by decide +kernel
theorem line1322at32 : checked cache 13 2 2 32 16 = true := by decide +kernel
theorem line1322at48 : checked cache 13 2 2 48 16 = true := by decide +kernel
theorem line1322at64 : checked cache 13 2 2 64 16 = true := by decide +kernel
theorem line1322at80 : checked cache 13 2 2 80 16 = true := by decide +kernel
theorem line1322at96 : checked cache 13 2 2 96 16 = true := by decide +kernel
theorem line1322at112 : checked cache 13 2 2 112 16 = true := by decide +kernel
theorem line1322at128 : checked cache 13 2 2 128 16 = true := by decide +kernel
theorem line1322at144 : checked cache 13 2 2 144 16 = true := by decide +kernel
theorem line1322at160 : checked cache 13 2 2 160 16 = true := by decide +kernel
theorem line1322at176 : checked cache 13 2 2 176 16 = true := by decide +kernel
theorem line1322at192 : checked cache 13 2 2 192 16 = true := by decide +kernel
theorem line1322at208 : checked cache 13 2 2 208 16 = true := by decide +kernel
theorem line1322at224 : checked cache 13 2 2 224 16 = true := by decide +kernel
theorem line1322at240 : checked cache 13 2 2 240 16 = true := by decide +kernel
theorem line1322at256 : checked cache 13 2 2 256 16 = true := by decide +kernel
theorem line1322at272 : checked cache 13 2 2 272 16 = true := by decide +kernel
theorem line1322at288 : checked cache 13 2 2 288 16 = true := by decide +kernel
theorem line1322at304 : checked cache 13 2 2 304 16 = true := by decide +kernel
theorem line1322at320 : checked cache 13 2 2 320 8 = true := by decide +kernel

theorem safe1322 : Passed 13 2 2 :=
  pass_check (k:=328) (combine_check (x:=160) (y:=168) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1322at0 line1322at16) (combine_check (x:=16) (y:=32) line1322at32 (combine_check (x:=16) (y:=16) line1322at48 line1322at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1322at80 line1322at96) (combine_check (x:=16) (y:=32) line1322at112 (combine_check (x:=16) (y:=16) line1322at128 line1322at144)))) (combine_check (x:=80) (y:=88) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1322at160 line1322at176) (combine_check (x:=16) (y:=32) line1322at192 (combine_check (x:=16) (y:=16) line1322at208 line1322at224))) (combine_check (x:=48) (y:=40) (combine_check (x:=16) (y:=32) line1322at240 (combine_check (x:=16) (y:=16) line1322at256 line1322at272)) (combine_check (x:=16) (y:=24) line1322at288 (combine_check (x:=16) (y:=8) line1322at304 line1322at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1322
