import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest272_ok : fansCheck 272 1 = true := by decide +kernel

private theorem fanTest272 : Range (fun t ↦ fan t = true) 272 273 :=
  fans_sound (start := 272) (n := 1) fanTest272_ok

private theorem fanTest273_ok : fansCheck 273 1 = true := by decide +kernel

private theorem fanTest273 : Range (fun t ↦ fan t = true) 273 274 :=
  fans_sound (start := 273) (n := 1) fanTest273_ok

private theorem fanTest274_ok : fansCheck 274 1 = true := by decide +kernel

private theorem fanTest274 : Range (fun t ↦ fan t = true) 274 275 :=
  fans_sound (start := 274) (n := 1) fanTest274_ok

private theorem fanTest275_ok : fansCheck 275 1 = true := by decide +kernel

private theorem fanTest275 : Range (fun t ↦ fan t = true) 275 276 :=
  fans_sound (start := 275) (n := 1) fanTest275_ok

private theorem fanTest276_ok : fansCheck 276 1 = true := by decide +kernel

private theorem fanTest276 : Range (fun t ↦ fan t = true) 276 277 :=
  fans_sound (start := 276) (n := 1) fanTest276_ok

private theorem fanTest277_ok : fansCheck 277 1 = true := by decide +kernel

private theorem fanTest277 : Range (fun t ↦ fan t = true) 277 278 :=
  fans_sound (start := 277) (n := 1) fanTest277_ok

private theorem fanTest278_ok : fansCheck 278 1 = true := by decide +kernel

private theorem fanTest278 : Range (fun t ↦ fan t = true) 278 279 :=
  fans_sound (start := 278) (n := 1) fanTest278_ok

private theorem fanTest279_ok : fansCheck 279 1 = true := by decide +kernel

private theorem fanTest279 : Range (fun t ↦ fan t = true) 279 280 :=
  fans_sound (start := 279) (n := 1) fanTest279_ok

private theorem fanTest280_ok : fansCheck 280 1 = true := by decide +kernel

private theorem fanTest280 : Range (fun t ↦ fan t = true) 280 281 :=
  fans_sound (start := 280) (n := 1) fanTest280_ok

private theorem fanTest281_ok : fansCheck 281 1 = true := by decide +kernel

private theorem fanTest281 : Range (fun t ↦ fan t = true) 281 282 :=
  fans_sound (start := 281) (n := 1) fanTest281_ok

private theorem fanTest282_ok : fansCheck 282 1 = true := by decide +kernel

private theorem fanTest282 : Range (fun t ↦ fan t = true) 282 283 :=
  fans_sound (start := 282) (n := 1) fanTest282_ok

private theorem fanTest283_ok : fansCheck 283 1 = true := by decide +kernel

private theorem fanTest283 : Range (fun t ↦ fan t = true) 283 284 :=
  fans_sound (start := 283) (n := 1) fanTest283_ok

private theorem fanTest284_ok : fansCheck 284 1 = true := by decide +kernel

private theorem fanTest284 : Range (fun t ↦ fan t = true) 284 285 :=
  fans_sound (start := 284) (n := 1) fanTest284_ok

private theorem fanTest285_ok : fansCheck 285 1 = true := by decide +kernel

private theorem fanTest285 : Range (fun t ↦ fan t = true) 285 286 :=
  fans_sound (start := 285) (n := 1) fanTest285_ok

private theorem fanTest286_ok : fansCheck 286 1 = true := by decide +kernel

private theorem fanTest286 : Range (fun t ↦ fan t = true) 286 287 :=
  fans_sound (start := 286) (n := 1) fanTest286_ok

private theorem fanTest287_ok : fansCheck 287 1 = true := by decide +kernel

private theorem fanTest287 : Range (fun t ↦ fan t = true) 287 288 :=
  fans_sound (start := 287) (n := 1) fanTest287_ok

theorem fanSpan272 : Range (fun t ↦ fan t = true) 272 288 :=
  (join (join (join (join fanTest272 fanTest273) (join fanTest274 fanTest275)) (join (join fanTest276 fanTest277) (join fanTest278 fanTest279))) (join (join (join fanTest280 fanTest281) (join fanTest282 fanTest283)) (join (join fanTest284 fanTest285) (join fanTest286 fanTest287))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan272
