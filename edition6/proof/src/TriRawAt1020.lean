import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line1020at0 : checked cache 10 2 0 0 16 = true := by decide +kernel
theorem line1020at16 : checked cache 10 2 0 16 16 = true := by decide +kernel
theorem line1020at32 : checked cache 10 2 0 32 16 = true := by decide +kernel
theorem line1020at48 : checked cache 10 2 0 48 16 = true := by decide +kernel
theorem line1020at64 : checked cache 10 2 0 64 16 = true := by decide +kernel
theorem line1020at80 : checked cache 10 2 0 80 16 = true := by decide +kernel
theorem line1020at96 : checked cache 10 2 0 96 16 = true := by decide +kernel
theorem line1020at112 : checked cache 10 2 0 112 16 = true := by decide +kernel
theorem line1020at128 : checked cache 10 2 0 128 16 = true := by decide +kernel
theorem line1020at144 : checked cache 10 2 0 144 16 = true := by decide +kernel
theorem line1020at160 : checked cache 10 2 0 160 16 = true := by decide +kernel
theorem line1020at176 : checked cache 10 2 0 176 16 = true := by decide +kernel
theorem line1020at192 : checked cache 10 2 0 192 16 = true := by decide +kernel
theorem line1020at208 : checked cache 10 2 0 208 16 = true := by decide +kernel
theorem line1020at224 : checked cache 10 2 0 224 16 = true := by decide +kernel
theorem line1020at240 : checked cache 10 2 0 240 16 = true := by decide +kernel
theorem line1020at256 : checked cache 10 2 0 256 16 = true := by decide +kernel
theorem line1020at272 : checked cache 10 2 0 272 16 = true := by decide +kernel
theorem line1020at288 : checked cache 10 2 0 288 16 = true := by decide +kernel
theorem line1020at304 : checked cache 10 2 0 304 12 = true := by decide +kernel

theorem safe1020 : Passed 10 2 0 :=
  pass_check (k:=316) (combine_check (x:=160) (y:=156) (combine_check (x:=80) (y:=80) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1020at0 line1020at16) (combine_check (x:=16) (y:=32) line1020at32 (combine_check (x:=16) (y:=16) line1020at48 line1020at64))) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1020at80 line1020at96) (combine_check (x:=16) (y:=32) line1020at112 (combine_check (x:=16) (y:=16) line1020at128 line1020at144)))) (combine_check (x:=80) (y:=76) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line1020at160 line1020at176) (combine_check (x:=16) (y:=32) line1020at192 (combine_check (x:=16) (y:=16) line1020at208 line1020at224))) (combine_check (x:=32) (y:=44) (combine_check (x:=16) (y:=16) line1020at240 line1020at256) (combine_check (x:=16) (y:=28) line1020at272 (combine_check (x:=16) (y:=12) line1020at288 line1020at304))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe1020
