import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest240_ok : fansCheck 240 1 = true := by decide +kernel

private theorem fanTest240 : Range (fun t ↦ fan t = true) 240 241 :=
  fans_sound (start := 240) (n := 1) fanTest240_ok

private theorem fanTest241_ok : fansCheck 241 1 = true := by decide +kernel

private theorem fanTest241 : Range (fun t ↦ fan t = true) 241 242 :=
  fans_sound (start := 241) (n := 1) fanTest241_ok

private theorem fanTest242_ok : fansCheck 242 1 = true := by decide +kernel

private theorem fanTest242 : Range (fun t ↦ fan t = true) 242 243 :=
  fans_sound (start := 242) (n := 1) fanTest242_ok

private theorem fanTest243_ok : fansCheck 243 1 = true := by decide +kernel

private theorem fanTest243 : Range (fun t ↦ fan t = true) 243 244 :=
  fans_sound (start := 243) (n := 1) fanTest243_ok

private theorem fanTest244_ok : fansCheck 244 1 = true := by decide +kernel

private theorem fanTest244 : Range (fun t ↦ fan t = true) 244 245 :=
  fans_sound (start := 244) (n := 1) fanTest244_ok

private theorem fanTest245_ok : fansCheck 245 1 = true := by decide +kernel

private theorem fanTest245 : Range (fun t ↦ fan t = true) 245 246 :=
  fans_sound (start := 245) (n := 1) fanTest245_ok

private theorem fanTest246_ok : fansCheck 246 1 = true := by decide +kernel

private theorem fanTest246 : Range (fun t ↦ fan t = true) 246 247 :=
  fans_sound (start := 246) (n := 1) fanTest246_ok

private theorem fanTest247_ok : fansCheck 247 1 = true := by decide +kernel

private theorem fanTest247 : Range (fun t ↦ fan t = true) 247 248 :=
  fans_sound (start := 247) (n := 1) fanTest247_ok

private theorem fanTest248_ok : fansCheck 248 1 = true := by decide +kernel

private theorem fanTest248 : Range (fun t ↦ fan t = true) 248 249 :=
  fans_sound (start := 248) (n := 1) fanTest248_ok

private theorem fanTest249_ok : fansCheck 249 1 = true := by decide +kernel

private theorem fanTest249 : Range (fun t ↦ fan t = true) 249 250 :=
  fans_sound (start := 249) (n := 1) fanTest249_ok

private theorem fanTest250_ok : fansCheck 250 1 = true := by decide +kernel

private theorem fanTest250 : Range (fun t ↦ fan t = true) 250 251 :=
  fans_sound (start := 250) (n := 1) fanTest250_ok

private theorem fanTest251_ok : fansCheck 251 1 = true := by decide +kernel

private theorem fanTest251 : Range (fun t ↦ fan t = true) 251 252 :=
  fans_sound (start := 251) (n := 1) fanTest251_ok

private theorem fanTest252_ok : fansCheck 252 1 = true := by decide +kernel

private theorem fanTest252 : Range (fun t ↦ fan t = true) 252 253 :=
  fans_sound (start := 252) (n := 1) fanTest252_ok

private theorem fanTest253_ok : fansCheck 253 1 = true := by decide +kernel

private theorem fanTest253 : Range (fun t ↦ fan t = true) 253 254 :=
  fans_sound (start := 253) (n := 1) fanTest253_ok

private theorem fanTest254_ok : fansCheck 254 1 = true := by decide +kernel

private theorem fanTest254 : Range (fun t ↦ fan t = true) 254 255 :=
  fans_sound (start := 254) (n := 1) fanTest254_ok

private theorem fanTest255_ok : fansCheck 255 1 = true := by decide +kernel

private theorem fanTest255 : Range (fun t ↦ fan t = true) 255 256 :=
  fans_sound (start := 255) (n := 1) fanTest255_ok

theorem fanSpan240 : Range (fun t ↦ fan t = true) 240 256 :=
  (join (join (join (join fanTest240 fanTest241) (join fanTest242 fanTest243)) (join (join fanTest244 fanTest245) (join fanTest246 fanTest247))) (join (join (join fanTest248 fanTest249) (join fanTest250 fanTest251)) (join (join fanTest252 fanTest253) (join fanTest254 fanTest255))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan240
