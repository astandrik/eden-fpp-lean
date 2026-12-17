import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest368_ok : fansCheck 368 1 = true := by decide +kernel

private theorem fanTest368 : Range (fun t ↦ fan t = true) 368 369 :=
  fans_sound (start := 368) (n := 1) fanTest368_ok

private theorem fanTest369_ok : fansCheck 369 1 = true := by decide +kernel

private theorem fanTest369 : Range (fun t ↦ fan t = true) 369 370 :=
  fans_sound (start := 369) (n := 1) fanTest369_ok

private theorem fanTest370_ok : fansCheck 370 1 = true := by decide +kernel

private theorem fanTest370 : Range (fun t ↦ fan t = true) 370 371 :=
  fans_sound (start := 370) (n := 1) fanTest370_ok

private theorem fanTest371_ok : fansCheck 371 1 = true := by decide +kernel

private theorem fanTest371 : Range (fun t ↦ fan t = true) 371 372 :=
  fans_sound (start := 371) (n := 1) fanTest371_ok

private theorem fanTest372_ok : fansCheck 372 1 = true := by decide +kernel

private theorem fanTest372 : Range (fun t ↦ fan t = true) 372 373 :=
  fans_sound (start := 372) (n := 1) fanTest372_ok

private theorem fanTest373_ok : fansCheck 373 1 = true := by decide +kernel

private theorem fanTest373 : Range (fun t ↦ fan t = true) 373 374 :=
  fans_sound (start := 373) (n := 1) fanTest373_ok

private theorem fanTest374_ok : fansCheck 374 1 = true := by decide +kernel

private theorem fanTest374 : Range (fun t ↦ fan t = true) 374 375 :=
  fans_sound (start := 374) (n := 1) fanTest374_ok

private theorem fanTest375_ok : fansCheck 375 1 = true := by decide +kernel

private theorem fanTest375 : Range (fun t ↦ fan t = true) 375 376 :=
  fans_sound (start := 375) (n := 1) fanTest375_ok

private theorem fanTest376_ok : fansCheck 376 1 = true := by decide +kernel

private theorem fanTest376 : Range (fun t ↦ fan t = true) 376 377 :=
  fans_sound (start := 376) (n := 1) fanTest376_ok

private theorem fanTest377_ok : fansCheck 377 1 = true := by decide +kernel

private theorem fanTest377 : Range (fun t ↦ fan t = true) 377 378 :=
  fans_sound (start := 377) (n := 1) fanTest377_ok

private theorem fanTest378_ok : fansCheck 378 1 = true := by decide +kernel

private theorem fanTest378 : Range (fun t ↦ fan t = true) 378 379 :=
  fans_sound (start := 378) (n := 1) fanTest378_ok

private theorem fanTest379_ok : fansCheck 379 1 = true := by decide +kernel

private theorem fanTest379 : Range (fun t ↦ fan t = true) 379 380 :=
  fans_sound (start := 379) (n := 1) fanTest379_ok

private theorem fanTest380_ok : fansCheck 380 1 = true := by decide +kernel

private theorem fanTest380 : Range (fun t ↦ fan t = true) 380 381 :=
  fans_sound (start := 380) (n := 1) fanTest380_ok

private theorem fanTest381_ok : fansCheck 381 1 = true := by decide +kernel

private theorem fanTest381 : Range (fun t ↦ fan t = true) 381 382 :=
  fans_sound (start := 381) (n := 1) fanTest381_ok

private theorem fanTest382_ok : fansCheck 382 1 = true := by decide +kernel

private theorem fanTest382 : Range (fun t ↦ fan t = true) 382 383 :=
  fans_sound (start := 382) (n := 1) fanTest382_ok

private theorem fanTest383_ok : fansCheck 383 1 = true := by decide +kernel

private theorem fanTest383 : Range (fun t ↦ fan t = true) 383 384 :=
  fans_sound (start := 383) (n := 1) fanTest383_ok

theorem fanSpan368 : Range (fun t ↦ fan t = true) 368 384 :=
  (join (join (join (join fanTest368 fanTest369) (join fanTest370 fanTest371)) (join (join fanTest372 fanTest373) (join fanTest374 fanTest375))) (join (join (join fanTest376 fanTest377) (join fanTest378 fanTest379)) (join (join fanTest380 fanTest381) (join fanTest382 fanTest383))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan368
