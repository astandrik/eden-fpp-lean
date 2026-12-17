import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest416_ok : fansCheck 416 1 = true := by decide +kernel

private theorem fanTest416 : Range (fun t ↦ fan t = true) 416 417 :=
  fans_sound (start := 416) (n := 1) fanTest416_ok

private theorem fanTest417_ok : fansCheck 417 1 = true := by decide +kernel

private theorem fanTest417 : Range (fun t ↦ fan t = true) 417 418 :=
  fans_sound (start := 417) (n := 1) fanTest417_ok

private theorem fanTest418_ok : fansCheck 418 1 = true := by decide +kernel

private theorem fanTest418 : Range (fun t ↦ fan t = true) 418 419 :=
  fans_sound (start := 418) (n := 1) fanTest418_ok

private theorem fanTest419_ok : fansCheck 419 1 = true := by decide +kernel

private theorem fanTest419 : Range (fun t ↦ fan t = true) 419 420 :=
  fans_sound (start := 419) (n := 1) fanTest419_ok

private theorem fanTest420_ok : fansCheck 420 1 = true := by decide +kernel

private theorem fanTest420 : Range (fun t ↦ fan t = true) 420 421 :=
  fans_sound (start := 420) (n := 1) fanTest420_ok

private theorem fanTest421_ok : fansCheck 421 1 = true := by decide +kernel

private theorem fanTest421 : Range (fun t ↦ fan t = true) 421 422 :=
  fans_sound (start := 421) (n := 1) fanTest421_ok

private theorem fanTest422_ok : fansCheck 422 1 = true := by decide +kernel

private theorem fanTest422 : Range (fun t ↦ fan t = true) 422 423 :=
  fans_sound (start := 422) (n := 1) fanTest422_ok

private theorem fanTest423_ok : fansCheck 423 1 = true := by decide +kernel

private theorem fanTest423 : Range (fun t ↦ fan t = true) 423 424 :=
  fans_sound (start := 423) (n := 1) fanTest423_ok

private theorem fanTest424_ok : fansCheck 424 1 = true := by decide +kernel

private theorem fanTest424 : Range (fun t ↦ fan t = true) 424 425 :=
  fans_sound (start := 424) (n := 1) fanTest424_ok

private theorem fanTest425_ok : fansCheck 425 1 = true := by decide +kernel

private theorem fanTest425 : Range (fun t ↦ fan t = true) 425 426 :=
  fans_sound (start := 425) (n := 1) fanTest425_ok

private theorem fanTest426_ok : fansCheck 426 1 = true := by decide +kernel

private theorem fanTest426 : Range (fun t ↦ fan t = true) 426 427 :=
  fans_sound (start := 426) (n := 1) fanTest426_ok

private theorem fanTest427_ok : fansCheck 427 1 = true := by decide +kernel

private theorem fanTest427 : Range (fun t ↦ fan t = true) 427 428 :=
  fans_sound (start := 427) (n := 1) fanTest427_ok

private theorem fanTest428_ok : fansCheck 428 1 = true := by decide +kernel

private theorem fanTest428 : Range (fun t ↦ fan t = true) 428 429 :=
  fans_sound (start := 428) (n := 1) fanTest428_ok

private theorem fanTest429_ok : fansCheck 429 1 = true := by decide +kernel

private theorem fanTest429 : Range (fun t ↦ fan t = true) 429 430 :=
  fans_sound (start := 429) (n := 1) fanTest429_ok

private theorem fanTest430_ok : fansCheck 430 1 = true := by decide +kernel

private theorem fanTest430 : Range (fun t ↦ fan t = true) 430 431 :=
  fans_sound (start := 430) (n := 1) fanTest430_ok

private theorem fanTest431_ok : fansCheck 431 1 = true := by decide +kernel

private theorem fanTest431 : Range (fun t ↦ fan t = true) 431 432 :=
  fans_sound (start := 431) (n := 1) fanTest431_ok

theorem fanSpan416 : Range (fun t ↦ fan t = true) 416 432 :=
  (join (join (join (join fanTest416 fanTest417) (join fanTest418 fanTest419)) (join (join fanTest420 fanTest421) (join fanTest422 fanTest423))) (join (join (join fanTest424 fanTest425) (join fanTest426 fanTest427)) (join (join fanTest428 fanTest429) (join fanTest430 fanTest431))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan416
