import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest352_ok : fansCheck 352 1 = true := by decide +kernel

private theorem fanTest352 : Range (fun t ↦ fan t = true) 352 353 :=
  fans_sound (start := 352) (n := 1) fanTest352_ok

private theorem fanTest353_ok : fansCheck 353 1 = true := by decide +kernel

private theorem fanTest353 : Range (fun t ↦ fan t = true) 353 354 :=
  fans_sound (start := 353) (n := 1) fanTest353_ok

private theorem fanTest354_ok : fansCheck 354 1 = true := by decide +kernel

private theorem fanTest354 : Range (fun t ↦ fan t = true) 354 355 :=
  fans_sound (start := 354) (n := 1) fanTest354_ok

private theorem fanTest355_ok : fansCheck 355 1 = true := by decide +kernel

private theorem fanTest355 : Range (fun t ↦ fan t = true) 355 356 :=
  fans_sound (start := 355) (n := 1) fanTest355_ok

private theorem fanTest356_ok : fansCheck 356 1 = true := by decide +kernel

private theorem fanTest356 : Range (fun t ↦ fan t = true) 356 357 :=
  fans_sound (start := 356) (n := 1) fanTest356_ok

private theorem fanTest357_ok : fansCheck 357 1 = true := by decide +kernel

private theorem fanTest357 : Range (fun t ↦ fan t = true) 357 358 :=
  fans_sound (start := 357) (n := 1) fanTest357_ok

private theorem fanTest358_ok : fansCheck 358 1 = true := by decide +kernel

private theorem fanTest358 : Range (fun t ↦ fan t = true) 358 359 :=
  fans_sound (start := 358) (n := 1) fanTest358_ok

private theorem fanTest359_ok : fansCheck 359 1 = true := by decide +kernel

private theorem fanTest359 : Range (fun t ↦ fan t = true) 359 360 :=
  fans_sound (start := 359) (n := 1) fanTest359_ok

private theorem fanTest360_ok : fansCheck 360 1 = true := by decide +kernel

private theorem fanTest360 : Range (fun t ↦ fan t = true) 360 361 :=
  fans_sound (start := 360) (n := 1) fanTest360_ok

private theorem fanTest361_ok : fansCheck 361 1 = true := by decide +kernel

private theorem fanTest361 : Range (fun t ↦ fan t = true) 361 362 :=
  fans_sound (start := 361) (n := 1) fanTest361_ok

private theorem fanTest362_ok : fansCheck 362 1 = true := by decide +kernel

private theorem fanTest362 : Range (fun t ↦ fan t = true) 362 363 :=
  fans_sound (start := 362) (n := 1) fanTest362_ok

private theorem fanTest363_ok : fansCheck 363 1 = true := by decide +kernel

private theorem fanTest363 : Range (fun t ↦ fan t = true) 363 364 :=
  fans_sound (start := 363) (n := 1) fanTest363_ok

private theorem fanTest364_ok : fansCheck 364 1 = true := by decide +kernel

private theorem fanTest364 : Range (fun t ↦ fan t = true) 364 365 :=
  fans_sound (start := 364) (n := 1) fanTest364_ok

private theorem fanTest365_ok : fansCheck 365 1 = true := by decide +kernel

private theorem fanTest365 : Range (fun t ↦ fan t = true) 365 366 :=
  fans_sound (start := 365) (n := 1) fanTest365_ok

private theorem fanTest366_ok : fansCheck 366 1 = true := by decide +kernel

private theorem fanTest366 : Range (fun t ↦ fan t = true) 366 367 :=
  fans_sound (start := 366) (n := 1) fanTest366_ok

private theorem fanTest367_ok : fansCheck 367 1 = true := by decide +kernel

private theorem fanTest367 : Range (fun t ↦ fan t = true) 367 368 :=
  fans_sound (start := 367) (n := 1) fanTest367_ok

theorem fanSpan352 : Range (fun t ↦ fan t = true) 352 368 :=
  (join (join (join (join fanTest352 fanTest353) (join fanTest354 fanTest355)) (join (join fanTest356 fanTest357) (join fanTest358 fanTest359))) (join (join (join fanTest360 fanTest361) (join fanTest362 fanTest363)) (join (join fanTest364 fanTest365) (join fanTest366 fanTest367))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan352
