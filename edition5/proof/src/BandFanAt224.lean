import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest224_ok : fansCheck 224 1 = true := by decide +kernel

private theorem fanTest224 : Range (fun t ↦ fan t = true) 224 225 :=
  fans_sound (start := 224) (n := 1) fanTest224_ok

private theorem fanTest225_ok : fansCheck 225 1 = true := by decide +kernel

private theorem fanTest225 : Range (fun t ↦ fan t = true) 225 226 :=
  fans_sound (start := 225) (n := 1) fanTest225_ok

private theorem fanTest226_ok : fansCheck 226 1 = true := by decide +kernel

private theorem fanTest226 : Range (fun t ↦ fan t = true) 226 227 :=
  fans_sound (start := 226) (n := 1) fanTest226_ok

private theorem fanTest227_ok : fansCheck 227 1 = true := by decide +kernel

private theorem fanTest227 : Range (fun t ↦ fan t = true) 227 228 :=
  fans_sound (start := 227) (n := 1) fanTest227_ok

private theorem fanTest228_ok : fansCheck 228 1 = true := by decide +kernel

private theorem fanTest228 : Range (fun t ↦ fan t = true) 228 229 :=
  fans_sound (start := 228) (n := 1) fanTest228_ok

private theorem fanTest229_ok : fansCheck 229 1 = true := by decide +kernel

private theorem fanTest229 : Range (fun t ↦ fan t = true) 229 230 :=
  fans_sound (start := 229) (n := 1) fanTest229_ok

private theorem fanTest230_ok : fansCheck 230 1 = true := by decide +kernel

private theorem fanTest230 : Range (fun t ↦ fan t = true) 230 231 :=
  fans_sound (start := 230) (n := 1) fanTest230_ok

private theorem fanTest231_ok : fansCheck 231 1 = true := by decide +kernel

private theorem fanTest231 : Range (fun t ↦ fan t = true) 231 232 :=
  fans_sound (start := 231) (n := 1) fanTest231_ok

private theorem fanTest232_ok : fansCheck 232 1 = true := by decide +kernel

private theorem fanTest232 : Range (fun t ↦ fan t = true) 232 233 :=
  fans_sound (start := 232) (n := 1) fanTest232_ok

private theorem fanTest233_ok : fansCheck 233 1 = true := by decide +kernel

private theorem fanTest233 : Range (fun t ↦ fan t = true) 233 234 :=
  fans_sound (start := 233) (n := 1) fanTest233_ok

private theorem fanTest234_ok : fansCheck 234 1 = true := by decide +kernel

private theorem fanTest234 : Range (fun t ↦ fan t = true) 234 235 :=
  fans_sound (start := 234) (n := 1) fanTest234_ok

private theorem fanTest235_ok : fansCheck 235 1 = true := by decide +kernel

private theorem fanTest235 : Range (fun t ↦ fan t = true) 235 236 :=
  fans_sound (start := 235) (n := 1) fanTest235_ok

private theorem fanTest236_ok : fansCheck 236 1 = true := by decide +kernel

private theorem fanTest236 : Range (fun t ↦ fan t = true) 236 237 :=
  fans_sound (start := 236) (n := 1) fanTest236_ok

private theorem fanTest237_ok : fansCheck 237 1 = true := by decide +kernel

private theorem fanTest237 : Range (fun t ↦ fan t = true) 237 238 :=
  fans_sound (start := 237) (n := 1) fanTest237_ok

private theorem fanTest238_ok : fansCheck 238 1 = true := by decide +kernel

private theorem fanTest238 : Range (fun t ↦ fan t = true) 238 239 :=
  fans_sound (start := 238) (n := 1) fanTest238_ok

private theorem fanTest239_ok : fansCheck 239 1 = true := by decide +kernel

private theorem fanTest239 : Range (fun t ↦ fan t = true) 239 240 :=
  fans_sound (start := 239) (n := 1) fanTest239_ok

theorem fanSpan224 : Range (fun t ↦ fan t = true) 224 240 :=
  (join (join (join (join fanTest224 fanTest225) (join fanTest226 fanTest227)) (join (join fanTest228 fanTest229) (join fanTest230 fanTest231))) (join (join (join fanTest232 fanTest233) (join fanTest234 fanTest235)) (join (join fanTest236 fanTest237) (join fanTest238 fanTest239))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan224
