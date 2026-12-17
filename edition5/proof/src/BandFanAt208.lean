import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest208_ok : fansCheck 208 1 = true := by decide +kernel

private theorem fanTest208 : Range (fun t ↦ fan t = true) 208 209 :=
  fans_sound (start := 208) (n := 1) fanTest208_ok

private theorem fanTest209_ok : fansCheck 209 1 = true := by decide +kernel

private theorem fanTest209 : Range (fun t ↦ fan t = true) 209 210 :=
  fans_sound (start := 209) (n := 1) fanTest209_ok

private theorem fanTest210_ok : fansCheck 210 1 = true := by decide +kernel

private theorem fanTest210 : Range (fun t ↦ fan t = true) 210 211 :=
  fans_sound (start := 210) (n := 1) fanTest210_ok

private theorem fanTest211_ok : fansCheck 211 1 = true := by decide +kernel

private theorem fanTest211 : Range (fun t ↦ fan t = true) 211 212 :=
  fans_sound (start := 211) (n := 1) fanTest211_ok

private theorem fanTest212_ok : fansCheck 212 1 = true := by decide +kernel

private theorem fanTest212 : Range (fun t ↦ fan t = true) 212 213 :=
  fans_sound (start := 212) (n := 1) fanTest212_ok

private theorem fanTest213_ok : fansCheck 213 1 = true := by decide +kernel

private theorem fanTest213 : Range (fun t ↦ fan t = true) 213 214 :=
  fans_sound (start := 213) (n := 1) fanTest213_ok

private theorem fanTest214_ok : fansCheck 214 1 = true := by decide +kernel

private theorem fanTest214 : Range (fun t ↦ fan t = true) 214 215 :=
  fans_sound (start := 214) (n := 1) fanTest214_ok

private theorem fanTest215_ok : fansCheck 215 1 = true := by decide +kernel

private theorem fanTest215 : Range (fun t ↦ fan t = true) 215 216 :=
  fans_sound (start := 215) (n := 1) fanTest215_ok

private theorem fanTest216_ok : fansCheck 216 1 = true := by decide +kernel

private theorem fanTest216 : Range (fun t ↦ fan t = true) 216 217 :=
  fans_sound (start := 216) (n := 1) fanTest216_ok

private theorem fanTest217_ok : fansCheck 217 1 = true := by decide +kernel

private theorem fanTest217 : Range (fun t ↦ fan t = true) 217 218 :=
  fans_sound (start := 217) (n := 1) fanTest217_ok

private theorem fanTest218_ok : fansCheck 218 1 = true := by decide +kernel

private theorem fanTest218 : Range (fun t ↦ fan t = true) 218 219 :=
  fans_sound (start := 218) (n := 1) fanTest218_ok

private theorem fanTest219_ok : fansCheck 219 1 = true := by decide +kernel

private theorem fanTest219 : Range (fun t ↦ fan t = true) 219 220 :=
  fans_sound (start := 219) (n := 1) fanTest219_ok

private theorem fanTest220_ok : fansCheck 220 1 = true := by decide +kernel

private theorem fanTest220 : Range (fun t ↦ fan t = true) 220 221 :=
  fans_sound (start := 220) (n := 1) fanTest220_ok

private theorem fanTest221_ok : fansCheck 221 1 = true := by decide +kernel

private theorem fanTest221 : Range (fun t ↦ fan t = true) 221 222 :=
  fans_sound (start := 221) (n := 1) fanTest221_ok

private theorem fanTest222_ok : fansCheck 222 1 = true := by decide +kernel

private theorem fanTest222 : Range (fun t ↦ fan t = true) 222 223 :=
  fans_sound (start := 222) (n := 1) fanTest222_ok

private theorem fanTest223_ok : fansCheck 223 1 = true := by decide +kernel

private theorem fanTest223 : Range (fun t ↦ fan t = true) 223 224 :=
  fans_sound (start := 223) (n := 1) fanTest223_ok

theorem fanSpan208 : Range (fun t ↦ fan t = true) 208 224 :=
  (join (join (join (join fanTest208 fanTest209) (join fanTest210 fanTest211)) (join (join fanTest212 fanTest213) (join fanTest214 fanTest215))) (join (join (join fanTest216 fanTest217) (join fanTest218 fanTest219)) (join (join fanTest220 fanTest221) (join fanTest222 fanTest223))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan208
