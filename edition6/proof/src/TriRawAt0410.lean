import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0410at0 : checked cache 4 1 0 0 16 = true := by decide +kernel
theorem line0410at16 : checked cache 4 1 0 16 16 = true := by decide +kernel
theorem line0410at32 : checked cache 4 1 0 32 16 = true := by decide +kernel
theorem line0410at48 : checked cache 4 1 0 48 16 = true := by decide +kernel
theorem line0410at64 : checked cache 4 1 0 64 16 = true := by decide +kernel
theorem line0410at80 : checked cache 4 1 0 80 16 = true := by decide +kernel
theorem line0410at96 : checked cache 4 1 0 96 16 = true := by decide +kernel
theorem line0410at112 : checked cache 4 1 0 112 16 = true := by decide +kernel
theorem line0410at128 : checked cache 4 1 0 128 16 = true := by decide +kernel
theorem line0410at144 : checked cache 4 1 0 144 16 = true := by decide +kernel
theorem line0410at160 : checked cache 4 1 0 160 16 = true := by decide +kernel
theorem line0410at176 : checked cache 4 1 0 176 16 = true := by decide +kernel
theorem line0410at192 : checked cache 4 1 0 192 16 = true := by decide +kernel
theorem line0410at208 : checked cache 4 1 0 208 16 = true := by decide +kernel
theorem line0410at224 : checked cache 4 1 0 224 16 = true := by decide +kernel
theorem line0410at240 : checked cache 4 1 0 240 16 = true := by decide +kernel
theorem line0410at256 : checked cache 4 1 0 256 16 = true := by decide +kernel
theorem line0410at272 : checked cache 4 1 0 272 16 = true := by decide +kernel
theorem line0410at288 : checked cache 4 1 0 288 4 = true := by decide +kernel

theorem safe0410 : Passed 4 1 0 :=
  pass_check (k:=292) (combine_check (x:=144) (y:=148) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0410at0 line0410at16) (combine_check (x:=16) (y:=16) line0410at32 line0410at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0410at64 line0410at80) (combine_check (x:=16) (y:=32) line0410at96 (combine_check (x:=16) (y:=16) line0410at112 line0410at128)))) (combine_check (x:=80) (y:=68) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0410at144 line0410at160) (combine_check (x:=16) (y:=32) line0410at176 (combine_check (x:=16) (y:=16) line0410at192 line0410at208))) (combine_check (x:=32) (y:=36) (combine_check (x:=16) (y:=16) line0410at224 line0410at240) (combine_check (x:=16) (y:=20) line0410at256 (combine_check (x:=16) (y:=4) line0410at272 line0410at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0410
