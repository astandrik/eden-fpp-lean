import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1301at0 : checked cache 13 0 1 0 16 = true := by decide +kernel
theorem line1301at16 : checked cache 13 0 1 16 16 = true := by decide +kernel
theorem line1301at32 : checked cache 13 0 1 32 16 = true := by decide +kernel
theorem line1301at48 : checked cache 13 0 1 48 16 = true := by decide +kernel
theorem line1301at64 : checked cache 13 0 1 64 16 = true := by decide +kernel
theorem line1301at80 : checked cache 13 0 1 80 16 = true := by decide +kernel
theorem line1301at96 : checked cache 13 0 1 96 16 = true := by decide +kernel
theorem line1301at112 : checked cache 13 0 1 112 16 = true := by decide +kernel
theorem line1301at128 : checked cache 13 0 1 128 16 = true := by decide +kernel
theorem line1301at144 : checked cache 13 0 1 144 16 = true := by decide +kernel
theorem line1301at160 : checked cache 13 0 1 160 16 = true := by decide +kernel
theorem line1301at176 : checked cache 13 0 1 176 16 = true := by decide +kernel
theorem line1301at192 : checked cache 13 0 1 192 16 = true := by decide +kernel
theorem line1301at208 : checked cache 13 0 1 208 16 = true := by decide +kernel
theorem line1301at224 : checked cache 13 0 1 224 16 = true := by decide +kernel
theorem line1301at240 : checked cache 13 0 1 240 16 = true := by decide +kernel
theorem line1301at256 : checked cache 13 0 1 256 16 = true := by decide +kernel
theorem line1301at272 : checked cache 13 0 1 272 16 = true := by decide +kernel
theorem line1301at288 : checked cache 13 0 1 288 16 = true := by decide +kernel
theorem line1301at304 : checked cache 13 0 1 304 16 = true := by decide +kernel
theorem line1301at320 : checked cache 13 0 1 320 8 = true := by decide +kernel

theorem safe1301 : Passed 13 0 1 :=
  pass_check (k:=328) (combine_check (x:=160) (y:=168) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1301at0 line1301at16) (combine_check (x:=16) (y:=32) line1301at32 (combine_check (x:=16) (y:=16) line1301at48 line1301at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1301at80 line1301at96) (combine_check (x:=16) (y:=32) line1301at112 (combine_check (x:=16) (y:=16) line1301at128 line1301at144)))) (combine_check (x:=80) (y:=88) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1301at160 line1301at176) (combine_check (x:=16) (y:=32) line1301at192 (combine_check (x:=16) (y:=16) line1301at208 line1301at224))) (combine_check (x:=48) (y:=40) (combine_check (x:=16) (y:=32) line1301at240 (combine_check (x:=16) (y:=16) line1301at256 line1301at272)) (combine_check (x:=16) (y:=24) line1301at288 (combine_check (x:=16) (y:=8) line1301at304 line1301at320))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1301
