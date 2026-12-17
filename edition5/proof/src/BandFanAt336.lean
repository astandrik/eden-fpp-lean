import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest336_ok : fansCheck 336 1 = true := by decide +kernel

private theorem fanTest336 : Range (fun t ↦ fan t = true) 336 337 :=
  fans_sound (start := 336) (n := 1) fanTest336_ok

private theorem fanTest337_ok : fansCheck 337 1 = true := by decide +kernel

private theorem fanTest337 : Range (fun t ↦ fan t = true) 337 338 :=
  fans_sound (start := 337) (n := 1) fanTest337_ok

private theorem fanTest338_ok : fansCheck 338 1 = true := by decide +kernel

private theorem fanTest338 : Range (fun t ↦ fan t = true) 338 339 :=
  fans_sound (start := 338) (n := 1) fanTest338_ok

private theorem fanTest339_ok : fansCheck 339 1 = true := by decide +kernel

private theorem fanTest339 : Range (fun t ↦ fan t = true) 339 340 :=
  fans_sound (start := 339) (n := 1) fanTest339_ok

private theorem fanTest340_ok : fansCheck 340 1 = true := by decide +kernel

private theorem fanTest340 : Range (fun t ↦ fan t = true) 340 341 :=
  fans_sound (start := 340) (n := 1) fanTest340_ok

private theorem fanTest341_ok : fansCheck 341 1 = true := by decide +kernel

private theorem fanTest341 : Range (fun t ↦ fan t = true) 341 342 :=
  fans_sound (start := 341) (n := 1) fanTest341_ok

private theorem fanTest342_ok : fansCheck 342 1 = true := by decide +kernel

private theorem fanTest342 : Range (fun t ↦ fan t = true) 342 343 :=
  fans_sound (start := 342) (n := 1) fanTest342_ok

private theorem fanTest343_ok : fansCheck 343 1 = true := by decide +kernel

private theorem fanTest343 : Range (fun t ↦ fan t = true) 343 344 :=
  fans_sound (start := 343) (n := 1) fanTest343_ok

private theorem fanTest344_ok : fansCheck 344 1 = true := by decide +kernel

private theorem fanTest344 : Range (fun t ↦ fan t = true) 344 345 :=
  fans_sound (start := 344) (n := 1) fanTest344_ok

private theorem fanTest345_ok : fansCheck 345 1 = true := by decide +kernel

private theorem fanTest345 : Range (fun t ↦ fan t = true) 345 346 :=
  fans_sound (start := 345) (n := 1) fanTest345_ok

private theorem fanTest346_ok : fansCheck 346 1 = true := by decide +kernel

private theorem fanTest346 : Range (fun t ↦ fan t = true) 346 347 :=
  fans_sound (start := 346) (n := 1) fanTest346_ok

private theorem fanTest347_ok : fansCheck 347 1 = true := by decide +kernel

private theorem fanTest347 : Range (fun t ↦ fan t = true) 347 348 :=
  fans_sound (start := 347) (n := 1) fanTest347_ok

private theorem fanTest348_ok : fansCheck 348 1 = true := by decide +kernel

private theorem fanTest348 : Range (fun t ↦ fan t = true) 348 349 :=
  fans_sound (start := 348) (n := 1) fanTest348_ok

private theorem fanTest349_ok : fansCheck 349 1 = true := by decide +kernel

private theorem fanTest349 : Range (fun t ↦ fan t = true) 349 350 :=
  fans_sound (start := 349) (n := 1) fanTest349_ok

private theorem fanTest350_ok : fansCheck 350 1 = true := by decide +kernel

private theorem fanTest350 : Range (fun t ↦ fan t = true) 350 351 :=
  fans_sound (start := 350) (n := 1) fanTest350_ok

private theorem fanTest351_ok : fansCheck 351 1 = true := by decide +kernel

private theorem fanTest351 : Range (fun t ↦ fan t = true) 351 352 :=
  fans_sound (start := 351) (n := 1) fanTest351_ok

theorem fanSpan336 : Range (fun t ↦ fan t = true) 336 352 :=
  (join (join (join (join fanTest336 fanTest337) (join fanTest338 fanTest339)) (join (join fanTest340 fanTest341) (join fanTest342 fanTest343))) (join (join (join fanTest344 fanTest345) (join fanTest346 fanTest347)) (join (join fanTest348 fanTest349) (join fanTest350 fanTest351))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan336
