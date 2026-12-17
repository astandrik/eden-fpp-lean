import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest432_ok : fansCheck 432 1 = true := by decide +kernel

private theorem fanTest432 : Range (fun t ↦ fan t = true) 432 433 :=
  fans_sound (start := 432) (n := 1) fanTest432_ok

private theorem fanTest433_ok : fansCheck 433 1 = true := by decide +kernel

private theorem fanTest433 : Range (fun t ↦ fan t = true) 433 434 :=
  fans_sound (start := 433) (n := 1) fanTest433_ok

private theorem fanTest434_ok : fansCheck 434 1 = true := by decide +kernel

private theorem fanTest434 : Range (fun t ↦ fan t = true) 434 435 :=
  fans_sound (start := 434) (n := 1) fanTest434_ok

private theorem fanTest435_ok : fansCheck 435 1 = true := by decide +kernel

private theorem fanTest435 : Range (fun t ↦ fan t = true) 435 436 :=
  fans_sound (start := 435) (n := 1) fanTest435_ok

private theorem fanTest436_ok : fansCheck 436 1 = true := by decide +kernel

private theorem fanTest436 : Range (fun t ↦ fan t = true) 436 437 :=
  fans_sound (start := 436) (n := 1) fanTest436_ok

private theorem fanTest437_ok : fansCheck 437 1 = true := by decide +kernel

private theorem fanTest437 : Range (fun t ↦ fan t = true) 437 438 :=
  fans_sound (start := 437) (n := 1) fanTest437_ok

private theorem fanTest438_ok : fansCheck 438 1 = true := by decide +kernel

private theorem fanTest438 : Range (fun t ↦ fan t = true) 438 439 :=
  fans_sound (start := 438) (n := 1) fanTest438_ok

private theorem fanTest439_ok : fansCheck 439 1 = true := by decide +kernel

private theorem fanTest439 : Range (fun t ↦ fan t = true) 439 440 :=
  fans_sound (start := 439) (n := 1) fanTest439_ok

private theorem fanTest440_ok : fansCheck 440 1 = true := by decide +kernel

private theorem fanTest440 : Range (fun t ↦ fan t = true) 440 441 :=
  fans_sound (start := 440) (n := 1) fanTest440_ok

private theorem fanTest441_ok : fansCheck 441 1 = true := by decide +kernel

private theorem fanTest441 : Range (fun t ↦ fan t = true) 441 442 :=
  fans_sound (start := 441) (n := 1) fanTest441_ok

private theorem fanTest442_ok : fansCheck 442 1 = true := by decide +kernel

private theorem fanTest442 : Range (fun t ↦ fan t = true) 442 443 :=
  fans_sound (start := 442) (n := 1) fanTest442_ok

private theorem fanTest443_ok : fansCheck 443 1 = true := by decide +kernel

private theorem fanTest443 : Range (fun t ↦ fan t = true) 443 444 :=
  fans_sound (start := 443) (n := 1) fanTest443_ok

private theorem fanTest444_ok : fansCheck 444 1 = true := by decide +kernel

private theorem fanTest444 : Range (fun t ↦ fan t = true) 444 445 :=
  fans_sound (start := 444) (n := 1) fanTest444_ok

private theorem fanTest445_ok : fansCheck 445 1 = true := by decide +kernel

private theorem fanTest445 : Range (fun t ↦ fan t = true) 445 446 :=
  fans_sound (start := 445) (n := 1) fanTest445_ok

private theorem fanTest446_ok : fansCheck 446 1 = true := by decide +kernel

private theorem fanTest446 : Range (fun t ↦ fan t = true) 446 447 :=
  fans_sound (start := 446) (n := 1) fanTest446_ok

theorem fanSpan432 : Range (fun t ↦ fan t = true) 432 447 :=
  (join (join (join fanTest432 (join fanTest433 fanTest434)) (join (join fanTest435 fanTest436) (join fanTest437 fanTest438))) (join (join (join fanTest439 fanTest440) (join fanTest441 fanTest442)) (join (join fanTest443 fanTest444) (join fanTest445 fanTest446))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan432
