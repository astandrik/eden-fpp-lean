import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest032_ok : fansCheck 32 1 = true := by decide +kernel

private theorem fanTest032 : Range (fun t ↦ fan t = true) 32 33 :=
  fans_sound (start := 32) (n := 1) fanTest032_ok

private theorem fanTest033_ok : fansCheck 33 1 = true := by decide +kernel

private theorem fanTest033 : Range (fun t ↦ fan t = true) 33 34 :=
  fans_sound (start := 33) (n := 1) fanTest033_ok

private theorem fanTest034_ok : fansCheck 34 1 = true := by decide +kernel

private theorem fanTest034 : Range (fun t ↦ fan t = true) 34 35 :=
  fans_sound (start := 34) (n := 1) fanTest034_ok

private theorem fanTest035_ok : fansCheck 35 1 = true := by decide +kernel

private theorem fanTest035 : Range (fun t ↦ fan t = true) 35 36 :=
  fans_sound (start := 35) (n := 1) fanTest035_ok

private theorem fanTest036_ok : fansCheck 36 1 = true := by decide +kernel

private theorem fanTest036 : Range (fun t ↦ fan t = true) 36 37 :=
  fans_sound (start := 36) (n := 1) fanTest036_ok

private theorem fanTest037_ok : fansCheck 37 1 = true := by decide +kernel

private theorem fanTest037 : Range (fun t ↦ fan t = true) 37 38 :=
  fans_sound (start := 37) (n := 1) fanTest037_ok

private theorem fanTest038_ok : fansCheck 38 1 = true := by decide +kernel

private theorem fanTest038 : Range (fun t ↦ fan t = true) 38 39 :=
  fans_sound (start := 38) (n := 1) fanTest038_ok

private theorem fanTest039_ok : fansCheck 39 1 = true := by decide +kernel

private theorem fanTest039 : Range (fun t ↦ fan t = true) 39 40 :=
  fans_sound (start := 39) (n := 1) fanTest039_ok

private theorem fanTest040_ok : fansCheck 40 1 = true := by decide +kernel

private theorem fanTest040 : Range (fun t ↦ fan t = true) 40 41 :=
  fans_sound (start := 40) (n := 1) fanTest040_ok

private theorem fanTest041_ok : fansCheck 41 1 = true := by decide +kernel

private theorem fanTest041 : Range (fun t ↦ fan t = true) 41 42 :=
  fans_sound (start := 41) (n := 1) fanTest041_ok

private theorem fanTest042_ok : fansCheck 42 1 = true := by decide +kernel

private theorem fanTest042 : Range (fun t ↦ fan t = true) 42 43 :=
  fans_sound (start := 42) (n := 1) fanTest042_ok

private theorem fanTest043_ok : fansCheck 43 1 = true := by decide +kernel

private theorem fanTest043 : Range (fun t ↦ fan t = true) 43 44 :=
  fans_sound (start := 43) (n := 1) fanTest043_ok

private theorem fanTest044_ok : fansCheck 44 1 = true := by decide +kernel

private theorem fanTest044 : Range (fun t ↦ fan t = true) 44 45 :=
  fans_sound (start := 44) (n := 1) fanTest044_ok

private theorem fanTest045_ok : fansCheck 45 1 = true := by decide +kernel

private theorem fanTest045 : Range (fun t ↦ fan t = true) 45 46 :=
  fans_sound (start := 45) (n := 1) fanTest045_ok

private theorem fanTest046_ok : fansCheck 46 1 = true := by decide +kernel

private theorem fanTest046 : Range (fun t ↦ fan t = true) 46 47 :=
  fans_sound (start := 46) (n := 1) fanTest046_ok

private theorem fanTest047_ok : fansCheck 47 1 = true := by decide +kernel

private theorem fanTest047 : Range (fun t ↦ fan t = true) 47 48 :=
  fans_sound (start := 47) (n := 1) fanTest047_ok

theorem fanSpan032 : Range (fun t ↦ fan t = true) 32 48 :=
  (join (join (join (join fanTest032 fanTest033) (join fanTest034 fanTest035)) (join (join fanTest036 fanTest037) (join fanTest038 fanTest039))) (join (join (join fanTest040 fanTest041) (join fanTest042 fanTest043)) (join (join fanTest044 fanTest045) (join fanTest046 fanTest047))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan032
