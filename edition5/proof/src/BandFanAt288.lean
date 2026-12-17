import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest288_ok : fansCheck 288 1 = true := by decide +kernel

private theorem fanTest288 : Range (fun t ↦ fan t = true) 288 289 :=
  fans_sound (start := 288) (n := 1) fanTest288_ok

private theorem fanTest289_ok : fansCheck 289 1 = true := by decide +kernel

private theorem fanTest289 : Range (fun t ↦ fan t = true) 289 290 :=
  fans_sound (start := 289) (n := 1) fanTest289_ok

private theorem fanTest290_ok : fansCheck 290 1 = true := by decide +kernel

private theorem fanTest290 : Range (fun t ↦ fan t = true) 290 291 :=
  fans_sound (start := 290) (n := 1) fanTest290_ok

private theorem fanTest291_ok : fansCheck 291 1 = true := by decide +kernel

private theorem fanTest291 : Range (fun t ↦ fan t = true) 291 292 :=
  fans_sound (start := 291) (n := 1) fanTest291_ok

private theorem fanTest292_ok : fansCheck 292 1 = true := by decide +kernel

private theorem fanTest292 : Range (fun t ↦ fan t = true) 292 293 :=
  fans_sound (start := 292) (n := 1) fanTest292_ok

private theorem fanTest293_ok : fansCheck 293 1 = true := by decide +kernel

private theorem fanTest293 : Range (fun t ↦ fan t = true) 293 294 :=
  fans_sound (start := 293) (n := 1) fanTest293_ok

private theorem fanTest294_ok : fansCheck 294 1 = true := by decide +kernel

private theorem fanTest294 : Range (fun t ↦ fan t = true) 294 295 :=
  fans_sound (start := 294) (n := 1) fanTest294_ok

private theorem fanTest295_ok : fansCheck 295 1 = true := by decide +kernel

private theorem fanTest295 : Range (fun t ↦ fan t = true) 295 296 :=
  fans_sound (start := 295) (n := 1) fanTest295_ok

private theorem fanTest296_ok : fansCheck 296 1 = true := by decide +kernel

private theorem fanTest296 : Range (fun t ↦ fan t = true) 296 297 :=
  fans_sound (start := 296) (n := 1) fanTest296_ok

private theorem fanTest297_ok : fansCheck 297 1 = true := by decide +kernel

private theorem fanTest297 : Range (fun t ↦ fan t = true) 297 298 :=
  fans_sound (start := 297) (n := 1) fanTest297_ok

private theorem fanTest298_ok : fansCheck 298 1 = true := by decide +kernel

private theorem fanTest298 : Range (fun t ↦ fan t = true) 298 299 :=
  fans_sound (start := 298) (n := 1) fanTest298_ok

private theorem fanTest299_ok : fansCheck 299 1 = true := by decide +kernel

private theorem fanTest299 : Range (fun t ↦ fan t = true) 299 300 :=
  fans_sound (start := 299) (n := 1) fanTest299_ok

private theorem fanTest300_ok : fansCheck 300 1 = true := by decide +kernel

private theorem fanTest300 : Range (fun t ↦ fan t = true) 300 301 :=
  fans_sound (start := 300) (n := 1) fanTest300_ok

private theorem fanTest301_ok : fansCheck 301 1 = true := by decide +kernel

private theorem fanTest301 : Range (fun t ↦ fan t = true) 301 302 :=
  fans_sound (start := 301) (n := 1) fanTest301_ok

private theorem fanTest302_ok : fansCheck 302 1 = true := by decide +kernel

private theorem fanTest302 : Range (fun t ↦ fan t = true) 302 303 :=
  fans_sound (start := 302) (n := 1) fanTest302_ok

private theorem fanTest303_ok : fansCheck 303 1 = true := by decide +kernel

private theorem fanTest303 : Range (fun t ↦ fan t = true) 303 304 :=
  fans_sound (start := 303) (n := 1) fanTest303_ok

theorem fanSpan288 : Range (fun t ↦ fan t = true) 288 304 :=
  (join (join (join (join fanTest288 fanTest289) (join fanTest290 fanTest291)) (join (join fanTest292 fanTest293) (join fanTest294 fanTest295))) (join (join (join fanTest296 fanTest297) (join fanTest298 fanTest299)) (join (join fanTest300 fanTest301) (join fanTest302 fanTest303))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan288
