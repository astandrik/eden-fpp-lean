import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest400_ok : fansCheck 400 1 = true := by decide +kernel

private theorem fanTest400 : Range (fun t ↦ fan t = true) 400 401 :=
  fans_sound (start := 400) (n := 1) fanTest400_ok

private theorem fanTest401_ok : fansCheck 401 1 = true := by decide +kernel

private theorem fanTest401 : Range (fun t ↦ fan t = true) 401 402 :=
  fans_sound (start := 401) (n := 1) fanTest401_ok

private theorem fanTest402_ok : fansCheck 402 1 = true := by decide +kernel

private theorem fanTest402 : Range (fun t ↦ fan t = true) 402 403 :=
  fans_sound (start := 402) (n := 1) fanTest402_ok

private theorem fanTest403_ok : fansCheck 403 1 = true := by decide +kernel

private theorem fanTest403 : Range (fun t ↦ fan t = true) 403 404 :=
  fans_sound (start := 403) (n := 1) fanTest403_ok

private theorem fanTest404_ok : fansCheck 404 1 = true := by decide +kernel

private theorem fanTest404 : Range (fun t ↦ fan t = true) 404 405 :=
  fans_sound (start := 404) (n := 1) fanTest404_ok

private theorem fanTest405_ok : fansCheck 405 1 = true := by decide +kernel

private theorem fanTest405 : Range (fun t ↦ fan t = true) 405 406 :=
  fans_sound (start := 405) (n := 1) fanTest405_ok

private theorem fanTest406_ok : fansCheck 406 1 = true := by decide +kernel

private theorem fanTest406 : Range (fun t ↦ fan t = true) 406 407 :=
  fans_sound (start := 406) (n := 1) fanTest406_ok

private theorem fanTest407_ok : fansCheck 407 1 = true := by decide +kernel

private theorem fanTest407 : Range (fun t ↦ fan t = true) 407 408 :=
  fans_sound (start := 407) (n := 1) fanTest407_ok

private theorem fanTest408_ok : fansCheck 408 1 = true := by decide +kernel

private theorem fanTest408 : Range (fun t ↦ fan t = true) 408 409 :=
  fans_sound (start := 408) (n := 1) fanTest408_ok

private theorem fanTest409_ok : fansCheck 409 1 = true := by decide +kernel

private theorem fanTest409 : Range (fun t ↦ fan t = true) 409 410 :=
  fans_sound (start := 409) (n := 1) fanTest409_ok

private theorem fanTest410_ok : fansCheck 410 1 = true := by decide +kernel

private theorem fanTest410 : Range (fun t ↦ fan t = true) 410 411 :=
  fans_sound (start := 410) (n := 1) fanTest410_ok

private theorem fanTest411_ok : fansCheck 411 1 = true := by decide +kernel

private theorem fanTest411 : Range (fun t ↦ fan t = true) 411 412 :=
  fans_sound (start := 411) (n := 1) fanTest411_ok

private theorem fanTest412_ok : fansCheck 412 1 = true := by decide +kernel

private theorem fanTest412 : Range (fun t ↦ fan t = true) 412 413 :=
  fans_sound (start := 412) (n := 1) fanTest412_ok

private theorem fanTest413_ok : fansCheck 413 1 = true := by decide +kernel

private theorem fanTest413 : Range (fun t ↦ fan t = true) 413 414 :=
  fans_sound (start := 413) (n := 1) fanTest413_ok

private theorem fanTest414_ok : fansCheck 414 1 = true := by decide +kernel

private theorem fanTest414 : Range (fun t ↦ fan t = true) 414 415 :=
  fans_sound (start := 414) (n := 1) fanTest414_ok

private theorem fanTest415_ok : fansCheck 415 1 = true := by decide +kernel

private theorem fanTest415 : Range (fun t ↦ fan t = true) 415 416 :=
  fans_sound (start := 415) (n := 1) fanTest415_ok

theorem fanSpan400 : Range (fun t ↦ fan t = true) 400 416 :=
  (join (join (join (join fanTest400 fanTest401) (join fanTest402 fanTest403)) (join (join fanTest404 fanTest405) (join fanTest406 fanTest407))) (join (join (join fanTest408 fanTest409) (join fanTest410 fanTest411)) (join (join fanTest412 fanTest413) (join fanTest414 fanTest415))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan400
