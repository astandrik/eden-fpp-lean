import TriRawCache

namespace EdenTri.Raw
set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 300000
theorem line0620at0 : checked cache 6 2 0 0 16 = true := by decide +kernel
theorem line0620at16 : checked cache 6 2 0 16 16 = true := by decide +kernel
theorem line0620at32 : checked cache 6 2 0 32 16 = true := by decide +kernel
theorem line0620at48 : checked cache 6 2 0 48 16 = true := by decide +kernel
theorem line0620at64 : checked cache 6 2 0 64 16 = true := by decide +kernel
theorem line0620at80 : checked cache 6 2 0 80 16 = true := by decide +kernel
theorem line0620at96 : checked cache 6 2 0 96 16 = true := by decide +kernel
theorem line0620at112 : checked cache 6 2 0 112 16 = true := by decide +kernel
theorem line0620at128 : checked cache 6 2 0 128 16 = true := by decide +kernel
theorem line0620at144 : checked cache 6 2 0 144 16 = true := by decide +kernel
theorem line0620at160 : checked cache 6 2 0 160 16 = true := by decide +kernel
theorem line0620at176 : checked cache 6 2 0 176 16 = true := by decide +kernel
theorem line0620at192 : checked cache 6 2 0 192 16 = true := by decide +kernel
theorem line0620at208 : checked cache 6 2 0 208 16 = true := by decide +kernel
theorem line0620at224 : checked cache 6 2 0 224 16 = true := by decide +kernel
theorem line0620at240 : checked cache 6 2 0 240 16 = true := by decide +kernel
theorem line0620at256 : checked cache 6 2 0 256 16 = true := by decide +kernel
theorem line0620at272 : checked cache 6 2 0 272 16 = true := by decide +kernel
theorem line0620at288 : checked cache 6 2 0 288 12 = true := by decide +kernel

theorem safe0620 : Passed 6 2 0 :=
  pass_check (k:=300) (combine_check (x:=144) (y:=156) (combine_check (x:=64) (y:=80) (combine_check (x:=32) (y:=32) (combine_check (x:=16) (y:=16) line0620at0 line0620at16) (combine_check (x:=16) (y:=16) line0620at32 line0620at48)) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0620at64 line0620at80) (combine_check (x:=16) (y:=32) line0620at96 (combine_check (x:=16) (y:=16) line0620at112 line0620at128)))) (combine_check (x:=80) (y:=76) (combine_check (x:=32) (y:=48) (combine_check (x:=16) (y:=16) line0620at144 line0620at160) (combine_check (x:=16) (y:=32) line0620at176 (combine_check (x:=16) (y:=16) line0620at192 line0620at208))) (combine_check (x:=32) (y:=44) (combine_check (x:=16) (y:=16) line0620at224 line0620at240) (combine_check (x:=16) (y:=28) line0620at256 (combine_check (x:=16) (y:=12) line0620at272 line0620at288))))) rfl

end EdenTri.Raw
#print axioms EdenTri.Raw.safe0620
