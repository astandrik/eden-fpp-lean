import Q7RawFitBridge
import Q7RawVerified
import Q7SRaw0823

namespace EdenQuad.Raw
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

open EdenSeven
theorem actual0823at0 : fitRange 8 2 3 c0823 0 10 = true := by decide +kernel
theorem actual0823at10 : fitRange 8 2 3 c0823 10 10 = true := by decide +kernel
theorem actual0823at20 : fitRange 8 2 3 c0823 20 10 = true := by decide +kernel
theorem actual0823at30 : fitRange 8 2 3 c0823 30 10 = true := by decide +kernel
theorem actual0823at40 : fitRange 8 2 3 c0823 40 10 = true := by decide +kernel
theorem actual0823at50 : fitRange 8 2 3 c0823 50 10 = true := by decide +kernel
theorem actual0823at60 : fitRange 8 2 3 c0823 60 10 = true := by decide +kernel
theorem actual0823at70 : fitRange 8 2 3 c0823 70 10 = true := by decide +kernel
theorem actual0823at80 : fitRange 8 2 3 c0823 80 10 = true := by decide +kernel
theorem actual0823at90 : fitRange 8 2 3 c0823 90 10 = true := by decide +kernel
theorem actual0823at100 : fitRange 8 2 3 c0823 100 10 = true := by decide +kernel
theorem actual0823at110 : fitRange 8 2 3 c0823 110 10 = true := by decide +kernel
theorem actual0823at120 : fitRange 8 2 3 c0823 120 10 = true := by decide +kernel
theorem actual0823at130 : fitRange 8 2 3 c0823 130 10 = true := by decide +kernel
theorem actual0823at140 : fitRange 8 2 3 c0823 140 10 = true := by decide +kernel
theorem actual0823at150 : fitRange 8 2 3 c0823 150 10 = true := by decide +kernel
theorem actual0823at160 : fitRange 8 2 3 c0823 160 10 = true := by decide +kernel
theorem actual0823at170 : fitRange 8 2 3 c0823 170 10 = true := by decide +kernel
theorem actual0823at180 : fitRange 8 2 3 c0823 180 10 = true := by decide +kernel
theorem actual0823at190 : fitRange 8 2 3 c0823 190 10 = true := by decide +kernel
theorem actual0823at200 : fitRange 8 2 3 c0823 200 10 = true := by decide +kernel
theorem actual0823at210 : fitRange 8 2 3 c0823 210 10 = true := by decide +kernel
theorem actual0823at220 : fitRange 8 2 3 c0823 220 10 = true := by decide +kernel
theorem actual0823at230 : fitRange 8 2 3 c0823 230 10 = true := by decide +kernel
theorem actual0823at240 : fitRange 8 2 3 c0823 240 10 = true := by decide +kernel
theorem actual0823at250 : fitRange 8 2 3 c0823 250 10 = true := by decide +kernel
theorem actual0823at260 : fitRange 8 2 3 c0823 260 10 = true := by decide +kernel
theorem actual0823at270 : fitRange 8 2 3 c0823 270 10 = true := by decide +kernel
theorem actual0823at280 : fitRange 8 2 3 c0823 280 10 = true := by decide +kernel
theorem actual0823at290 : fitRange 8 2 3 c0823 290 10 = true := by decide +kernel
theorem actual0823at300 : fitRange 8 2 3 c0823 300 8 = true := by decide +kernel

theorem fitted0823 : Fitted 8 2 3 c0823 := by
  have h : central 8 2 3 := by unfold central;omega
  exact fitted_of h (exact_all _ _ _ h) (fit_append (x:=150) (y:=158) (fit_append (x:=70) (y:=80) (fit_append (x:=30) (y:=40) (fit_append (x:=10) (y:=20) actual0823at0 (fit_append (x:=10) (y:=10) actual0823at10 actual0823at20)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0823at30 actual0823at40) (fit_append (x:=10) (y:=10) actual0823at50 actual0823at60))) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0823at70 actual0823at80) (fit_append (x:=10) (y:=10) actual0823at90 actual0823at100)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0823at110 actual0823at120) (fit_append (x:=10) (y:=10) actual0823at130 actual0823at140)))) (fit_append (x:=80) (y:=78) (fit_append (x:=40) (y:=40) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0823at150 actual0823at160) (fit_append (x:=10) (y:=10) actual0823at170 actual0823at180)) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0823at190 actual0823at200) (fit_append (x:=10) (y:=10) actual0823at210 actual0823at220))) (fit_append (x:=40) (y:=38) (fit_append (x:=20) (y:=20) (fit_append (x:=10) (y:=10) actual0823at230 actual0823at240) (fit_append (x:=10) (y:=10) actual0823at250 actual0823at260)) (fit_append (x:=20) (y:=18) (fit_append (x:=10) (y:=10) actual0823at270 actual0823at280) (fit_append (x:=10) (y:=8) actual0823at290 actual0823at300))))) (by decide +kernel) rfl

end EdenQuad.Raw
#print axioms EdenQuad.Raw.fitted0823
