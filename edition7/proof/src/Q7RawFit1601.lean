import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw1601

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual1601at0 : fitRange 16 0 1 c1601 0 10 = true := by decide +kernel
theorem actual1601at10 : fitRange 16 0 1 c1601 10 10 = true := by decide +kernel
theorem actual1601at20 : fitRange 16 0 1 c1601 20 10 = true := by decide +kernel
theorem actual1601at30 : fitRange 16 0 1 c1601 30 10 = true := by decide +kernel
theorem actual1601at40 : fitRange 16 0 1 c1601 40 10 = true := by decide +kernel
theorem actual1601at50 : fitRange 16 0 1 c1601 50 10 = true := by decide +kernel
theorem actual1601at60 : fitRange 16 0 1 c1601 60 10 = true := by decide +kernel
theorem actual1601at70 : fitRange 16 0 1 c1601 70 10 = true := by decide +kernel
theorem actual1601at80 : fitRange 16 0 1 c1601 80 10 = true := by decide +kernel
theorem actual1601at90 : fitRange 16 0 1 c1601 90 10 = true := by decide +kernel
theorem actual1601at100 : fitRange 16 0 1 c1601 100 10 = true := by decide +kernel
theorem actual1601at110 : fitRange 16 0 1 c1601 110 10 = true := by decide +kernel
theorem actual1601at120 : fitRange 16 0 1 c1601 120 10 = true := by decide +kernel
theorem actual1601at130 : fitRange 16 0 1 c1601 130 10 = true := by decide +kernel
theorem actual1601at140 : fitRange 16 0 1 c1601 140 10 = true := by decide +kernel
theorem actual1601at150 : fitRange 16 0 1 c1601 150 10 = true := by decide +kernel
theorem actual1601at160 : fitRange 16 0 1 c1601 160 10 = true := by decide +kernel
theorem actual1601at170 : fitRange 16 0 1 c1601 170 10 = true := by decide +kernel
theorem actual1601at180 : fitRange 16 0 1 c1601 180 10 = true := by decide +kernel
theorem actual1601at190 : fitRange 16 0 1 c1601 190 10 = true := by decide +kernel
theorem actual1601at200 : fitRange 16 0 1 c1601 200 10 = true := by decide +kernel
theorem actual1601at210 : fitRange 16 0 1 c1601 210 10 = true := by decide +kernel
theorem actual1601at220 : fitRange 16 0 1 c1601 220 10 = true := by decide +kernel
theorem actual1601at230 : fitRange 16 0 1 c1601 230 10 = true := by decide +kernel
theorem actual1601at240 : fitRange 16 0 1 c1601 240 10 = true := by decide +kernel
theorem actual1601at250 : fitRange 16 0 1 c1601 250 10 = true := by decide +kernel
theorem actual1601at260 : fitRange 16 0 1 c1601 260 10 = true := by decide +kernel
theorem actual1601at270 : fitRange 16 0 1 c1601 270 10 = true := by decide +kernel
theorem actual1601at280 : fitRange 16 0 1 c1601 280 10 = true := by decide +kernel
theorem actual1601at290 : fitRange 16 0 1 c1601 290 10 = true := by decide +kernel
theorem actual1601at300 : fitRange 16 0 1 c1601 300 10 = true := by decide +kernel
theorem actual1601at310 : fitRange 16 0 1 c1601 310 10 = true := by decide +kernel
theorem actual1601at320 : fitRange 16 0 1 c1601 320 10 = true := by decide +kernel
theorem actual1601at330 : fitRange 16 0 1 c1601 330 10 = true := by decide +kernel

theorem fitted1601 : Fitted 16 0 1 c1601 := by
  have h : central 16 0 1 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=170) (y:=170) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1601at0 actual1601at10) (fit_append (x:=10) (y:=10) actual1601at20 actual1601at30)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1601at40 actual1601at50) (fit_append (x:=10) (y:=10) actual1601at60 actual1601at70))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1601at80 actual1601at90) (fit_append (x:=10) (y:=10) actual1601at100 actual1601at110)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1601at120 actual1601at130) (fit_append (x:=10) (y:=20) actual1601at140 (fit_append (x:=10) (y:=10) actual1601at150 actual1601at160))))) (fit_append (x:=80) (y:=90) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1601at170 actual1601at180) (fit_append (x:=10) (y:=10) actual1601at190 actual1601at200)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1601at210 actual1601at220) (fit_append (x:=10) (y:=10) actual1601at230 actual1601at240))) (fit_append (x:=40) (y:=50) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual1601at250 actual1601at260) (fit_append (x:=10) (y:=10) actual1601at270 actual1601at280)) (fit_append (x:=20) (y:=30) (fit_append (x:=10) (y:=10) actual1601at290 actual1601at300) (fit_append (x:=10) (y:=20) actual1601at310 (fit_append (x:=10) (y:=10) actual1601at320 actual1601at330)))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted1601
