import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest384_ok : fansCheck 384 1 = true := by decide +kernel

private theorem fanTest384 : Range (fun t ↦ fan t = true) 384 385 :=
  fans_sound (start := 384) (n := 1) fanTest384_ok

private theorem fanTest385_ok : fansCheck 385 1 = true := by decide +kernel

private theorem fanTest385 : Range (fun t ↦ fan t = true) 385 386 :=
  fans_sound (start := 385) (n := 1) fanTest385_ok

private theorem fanTest386_ok : fansCheck 386 1 = true := by decide +kernel

private theorem fanTest386 : Range (fun t ↦ fan t = true) 386 387 :=
  fans_sound (start := 386) (n := 1) fanTest386_ok

private theorem fanTest387_ok : fansCheck 387 1 = true := by decide +kernel

private theorem fanTest387 : Range (fun t ↦ fan t = true) 387 388 :=
  fans_sound (start := 387) (n := 1) fanTest387_ok

private theorem fanTest388_ok : fansCheck 388 1 = true := by decide +kernel

private theorem fanTest388 : Range (fun t ↦ fan t = true) 388 389 :=
  fans_sound (start := 388) (n := 1) fanTest388_ok

private theorem fanTest389_ok : fansCheck 389 1 = true := by decide +kernel

private theorem fanTest389 : Range (fun t ↦ fan t = true) 389 390 :=
  fans_sound (start := 389) (n := 1) fanTest389_ok

private theorem fanTest390_ok : fansCheck 390 1 = true := by decide +kernel

private theorem fanTest390 : Range (fun t ↦ fan t = true) 390 391 :=
  fans_sound (start := 390) (n := 1) fanTest390_ok

private theorem fanTest391_ok : fansCheck 391 1 = true := by decide +kernel

private theorem fanTest391 : Range (fun t ↦ fan t = true) 391 392 :=
  fans_sound (start := 391) (n := 1) fanTest391_ok

private theorem fanTest392_ok : fansCheck 392 1 = true := by decide +kernel

private theorem fanTest392 : Range (fun t ↦ fan t = true) 392 393 :=
  fans_sound (start := 392) (n := 1) fanTest392_ok

private theorem fanTest393_ok : fansCheck 393 1 = true := by decide +kernel

private theorem fanTest393 : Range (fun t ↦ fan t = true) 393 394 :=
  fans_sound (start := 393) (n := 1) fanTest393_ok

private theorem fanTest394_ok : fansCheck 394 1 = true := by decide +kernel

private theorem fanTest394 : Range (fun t ↦ fan t = true) 394 395 :=
  fans_sound (start := 394) (n := 1) fanTest394_ok

private theorem fanTest395_ok : fansCheck 395 1 = true := by decide +kernel

private theorem fanTest395 : Range (fun t ↦ fan t = true) 395 396 :=
  fans_sound (start := 395) (n := 1) fanTest395_ok

private theorem fanTest396_ok : fansCheck 396 1 = true := by decide +kernel

private theorem fanTest396 : Range (fun t ↦ fan t = true) 396 397 :=
  fans_sound (start := 396) (n := 1) fanTest396_ok

private theorem fanTest397_ok : fansCheck 397 1 = true := by decide +kernel

private theorem fanTest397 : Range (fun t ↦ fan t = true) 397 398 :=
  fans_sound (start := 397) (n := 1) fanTest397_ok

private theorem fanTest398_ok : fansCheck 398 1 = true := by decide +kernel

private theorem fanTest398 : Range (fun t ↦ fan t = true) 398 399 :=
  fans_sound (start := 398) (n := 1) fanTest398_ok

private theorem fanTest399_ok : fansCheck 399 1 = true := by decide +kernel

private theorem fanTest399 : Range (fun t ↦ fan t = true) 399 400 :=
  fans_sound (start := 399) (n := 1) fanTest399_ok

theorem fanSpan384 : Range (fun t ↦ fan t = true) 384 400 :=
  (join (join (join (join fanTest384 fanTest385) (join fanTest386 fanTest387)) (join (join fanTest388 fanTest389) (join fanTest390 fanTest391))) (join (join (join fanTest392 fanTest393) (join fanTest394 fanTest395)) (join (join fanTest396 fanTest397) (join fanTest398 fanTest399))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan384
