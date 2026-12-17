import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest304_ok : fansCheck 304 1 = true := by decide +kernel

private theorem fanTest304 : Range (fun t ↦ fan t = true) 304 305 :=
  fans_sound (start := 304) (n := 1) fanTest304_ok

private theorem fanTest305_ok : fansCheck 305 1 = true := by decide +kernel

private theorem fanTest305 : Range (fun t ↦ fan t = true) 305 306 :=
  fans_sound (start := 305) (n := 1) fanTest305_ok

private theorem fanTest306_ok : fansCheck 306 1 = true := by decide +kernel

private theorem fanTest306 : Range (fun t ↦ fan t = true) 306 307 :=
  fans_sound (start := 306) (n := 1) fanTest306_ok

private theorem fanTest307_ok : fansCheck 307 1 = true := by decide +kernel

private theorem fanTest307 : Range (fun t ↦ fan t = true) 307 308 :=
  fans_sound (start := 307) (n := 1) fanTest307_ok

private theorem fanTest308_ok : fansCheck 308 1 = true := by decide +kernel

private theorem fanTest308 : Range (fun t ↦ fan t = true) 308 309 :=
  fans_sound (start := 308) (n := 1) fanTest308_ok

private theorem fanTest309_ok : fansCheck 309 1 = true := by decide +kernel

private theorem fanTest309 : Range (fun t ↦ fan t = true) 309 310 :=
  fans_sound (start := 309) (n := 1) fanTest309_ok

private theorem fanTest310_ok : fansCheck 310 1 = true := by decide +kernel

private theorem fanTest310 : Range (fun t ↦ fan t = true) 310 311 :=
  fans_sound (start := 310) (n := 1) fanTest310_ok

private theorem fanTest311_ok : fansCheck 311 1 = true := by decide +kernel

private theorem fanTest311 : Range (fun t ↦ fan t = true) 311 312 :=
  fans_sound (start := 311) (n := 1) fanTest311_ok

private theorem fanTest312_ok : fansCheck 312 1 = true := by decide +kernel

private theorem fanTest312 : Range (fun t ↦ fan t = true) 312 313 :=
  fans_sound (start := 312) (n := 1) fanTest312_ok

private theorem fanTest313_ok : fansCheck 313 1 = true := by decide +kernel

private theorem fanTest313 : Range (fun t ↦ fan t = true) 313 314 :=
  fans_sound (start := 313) (n := 1) fanTest313_ok

private theorem fanTest314_ok : fansCheck 314 1 = true := by decide +kernel

private theorem fanTest314 : Range (fun t ↦ fan t = true) 314 315 :=
  fans_sound (start := 314) (n := 1) fanTest314_ok

private theorem fanTest315_ok : fansCheck 315 1 = true := by decide +kernel

private theorem fanTest315 : Range (fun t ↦ fan t = true) 315 316 :=
  fans_sound (start := 315) (n := 1) fanTest315_ok

private theorem fanTest316_ok : fansCheck 316 1 = true := by decide +kernel

private theorem fanTest316 : Range (fun t ↦ fan t = true) 316 317 :=
  fans_sound (start := 316) (n := 1) fanTest316_ok

private theorem fanTest317_ok : fansCheck 317 1 = true := by decide +kernel

private theorem fanTest317 : Range (fun t ↦ fan t = true) 317 318 :=
  fans_sound (start := 317) (n := 1) fanTest317_ok

private theorem fanTest318_ok : fansCheck 318 1 = true := by decide +kernel

private theorem fanTest318 : Range (fun t ↦ fan t = true) 318 319 :=
  fans_sound (start := 318) (n := 1) fanTest318_ok

private theorem fanTest319_ok : fansCheck 319 1 = true := by decide +kernel

private theorem fanTest319 : Range (fun t ↦ fan t = true) 319 320 :=
  fans_sound (start := 319) (n := 1) fanTest319_ok

theorem fanSpan304 : Range (fun t ↦ fan t = true) 304 320 :=
  (join (join (join (join fanTest304 fanTest305) (join fanTest306 fanTest307)) (join (join fanTest308 fanTest309) (join fanTest310 fanTest311))) (join (join (join fanTest312 fanTest313) (join fanTest314 fanTest315)) (join (join fanTest316 fanTest317) (join fanTest318 fanTest319))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan304
