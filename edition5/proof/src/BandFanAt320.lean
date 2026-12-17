import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest320_ok : fansCheck 320 1 = true := by decide +kernel

private theorem fanTest320 : Range (fun t ↦ fan t = true) 320 321 :=
  fans_sound (start := 320) (n := 1) fanTest320_ok

private theorem fanTest321_ok : fansCheck 321 1 = true := by decide +kernel

private theorem fanTest321 : Range (fun t ↦ fan t = true) 321 322 :=
  fans_sound (start := 321) (n := 1) fanTest321_ok

private theorem fanTest322_ok : fansCheck 322 1 = true := by decide +kernel

private theorem fanTest322 : Range (fun t ↦ fan t = true) 322 323 :=
  fans_sound (start := 322) (n := 1) fanTest322_ok

private theorem fanTest323_ok : fansCheck 323 1 = true := by decide +kernel

private theorem fanTest323 : Range (fun t ↦ fan t = true) 323 324 :=
  fans_sound (start := 323) (n := 1) fanTest323_ok

private theorem fanTest324_ok : fansCheck 324 1 = true := by decide +kernel

private theorem fanTest324 : Range (fun t ↦ fan t = true) 324 325 :=
  fans_sound (start := 324) (n := 1) fanTest324_ok

private theorem fanTest325_ok : fansCheck 325 1 = true := by decide +kernel

private theorem fanTest325 : Range (fun t ↦ fan t = true) 325 326 :=
  fans_sound (start := 325) (n := 1) fanTest325_ok

private theorem fanTest326_ok : fansCheck 326 1 = true := by decide +kernel

private theorem fanTest326 : Range (fun t ↦ fan t = true) 326 327 :=
  fans_sound (start := 326) (n := 1) fanTest326_ok

private theorem fanTest327_ok : fansCheck 327 1 = true := by decide +kernel

private theorem fanTest327 : Range (fun t ↦ fan t = true) 327 328 :=
  fans_sound (start := 327) (n := 1) fanTest327_ok

private theorem fanTest328_ok : fansCheck 328 1 = true := by decide +kernel

private theorem fanTest328 : Range (fun t ↦ fan t = true) 328 329 :=
  fans_sound (start := 328) (n := 1) fanTest328_ok

private theorem fanTest329_ok : fansCheck 329 1 = true := by decide +kernel

private theorem fanTest329 : Range (fun t ↦ fan t = true) 329 330 :=
  fans_sound (start := 329) (n := 1) fanTest329_ok

private theorem fanTest330_ok : fansCheck 330 1 = true := by decide +kernel

private theorem fanTest330 : Range (fun t ↦ fan t = true) 330 331 :=
  fans_sound (start := 330) (n := 1) fanTest330_ok

private theorem fanTest331_ok : fansCheck 331 1 = true := by decide +kernel

private theorem fanTest331 : Range (fun t ↦ fan t = true) 331 332 :=
  fans_sound (start := 331) (n := 1) fanTest331_ok

private theorem fanTest332_ok : fansCheck 332 1 = true := by decide +kernel

private theorem fanTest332 : Range (fun t ↦ fan t = true) 332 333 :=
  fans_sound (start := 332) (n := 1) fanTest332_ok

private theorem fanTest333_ok : fansCheck 333 1 = true := by decide +kernel

private theorem fanTest333 : Range (fun t ↦ fan t = true) 333 334 :=
  fans_sound (start := 333) (n := 1) fanTest333_ok

private theorem fanTest334_ok : fansCheck 334 1 = true := by decide +kernel

private theorem fanTest334 : Range (fun t ↦ fan t = true) 334 335 :=
  fans_sound (start := 334) (n := 1) fanTest334_ok

private theorem fanTest335_ok : fansCheck 335 1 = true := by decide +kernel

private theorem fanTest335 : Range (fun t ↦ fan t = true) 335 336 :=
  fans_sound (start := 335) (n := 1) fanTest335_ok

theorem fanSpan320 : Range (fun t ↦ fan t = true) 320 336 :=
  (join (join (join (join fanTest320 fanTest321) (join fanTest322 fanTest323)) (join (join fanTest324 fanTest325) (join fanTest326 fanTest327))) (join (join (join fanTest328 fanTest329) (join fanTest330 fanTest331)) (join (join fanTest332 fanTest333) (join fanTest334 fanTest335))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan320
