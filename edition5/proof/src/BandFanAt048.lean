import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest048_ok : fansCheck 48 1 = true := by decide +kernel

private theorem fanTest048 : Range (fun t ↦ fan t = true) 48 49 :=
  fans_sound (start := 48) (n := 1) fanTest048_ok

private theorem fanTest049_ok : fansCheck 49 1 = true := by decide +kernel

private theorem fanTest049 : Range (fun t ↦ fan t = true) 49 50 :=
  fans_sound (start := 49) (n := 1) fanTest049_ok

private theorem fanTest050_ok : fansCheck 50 1 = true := by decide +kernel

private theorem fanTest050 : Range (fun t ↦ fan t = true) 50 51 :=
  fans_sound (start := 50) (n := 1) fanTest050_ok

private theorem fanTest051_ok : fansCheck 51 1 = true := by decide +kernel

private theorem fanTest051 : Range (fun t ↦ fan t = true) 51 52 :=
  fans_sound (start := 51) (n := 1) fanTest051_ok

private theorem fanTest052_ok : fansCheck 52 1 = true := by decide +kernel

private theorem fanTest052 : Range (fun t ↦ fan t = true) 52 53 :=
  fans_sound (start := 52) (n := 1) fanTest052_ok

private theorem fanTest053_ok : fansCheck 53 1 = true := by decide +kernel

private theorem fanTest053 : Range (fun t ↦ fan t = true) 53 54 :=
  fans_sound (start := 53) (n := 1) fanTest053_ok

private theorem fanTest054_ok : fansCheck 54 1 = true := by decide +kernel

private theorem fanTest054 : Range (fun t ↦ fan t = true) 54 55 :=
  fans_sound (start := 54) (n := 1) fanTest054_ok

private theorem fanTest055_ok : fansCheck 55 1 = true := by decide +kernel

private theorem fanTest055 : Range (fun t ↦ fan t = true) 55 56 :=
  fans_sound (start := 55) (n := 1) fanTest055_ok

private theorem fanTest056_ok : fansCheck 56 1 = true := by decide +kernel

private theorem fanTest056 : Range (fun t ↦ fan t = true) 56 57 :=
  fans_sound (start := 56) (n := 1) fanTest056_ok

private theorem fanTest057_ok : fansCheck 57 1 = true := by decide +kernel

private theorem fanTest057 : Range (fun t ↦ fan t = true) 57 58 :=
  fans_sound (start := 57) (n := 1) fanTest057_ok

private theorem fanTest058_ok : fansCheck 58 1 = true := by decide +kernel

private theorem fanTest058 : Range (fun t ↦ fan t = true) 58 59 :=
  fans_sound (start := 58) (n := 1) fanTest058_ok

private theorem fanTest059_ok : fansCheck 59 1 = true := by decide +kernel

private theorem fanTest059 : Range (fun t ↦ fan t = true) 59 60 :=
  fans_sound (start := 59) (n := 1) fanTest059_ok

private theorem fanTest060_ok : fansCheck 60 1 = true := by decide +kernel

private theorem fanTest060 : Range (fun t ↦ fan t = true) 60 61 :=
  fans_sound (start := 60) (n := 1) fanTest060_ok

private theorem fanTest061_ok : fansCheck 61 1 = true := by decide +kernel

private theorem fanTest061 : Range (fun t ↦ fan t = true) 61 62 :=
  fans_sound (start := 61) (n := 1) fanTest061_ok

private theorem fanTest062_ok : fansCheck 62 1 = true := by decide +kernel

private theorem fanTest062 : Range (fun t ↦ fan t = true) 62 63 :=
  fans_sound (start := 62) (n := 1) fanTest062_ok

private theorem fanTest063_ok : fansCheck 63 1 = true := by decide +kernel

private theorem fanTest063 : Range (fun t ↦ fan t = true) 63 64 :=
  fans_sound (start := 63) (n := 1) fanTest063_ok

theorem fanSpan048 : Range (fun t ↦ fan t = true) 48 64 :=
  (join (join (join (join fanTest048 fanTest049) (join fanTest050 fanTest051)) (join (join fanTest052 fanTest053) (join fanTest054 fanTest055))) (join (join (join fanTest056 fanTest057) (join fanTest058 fanTest059)) (join (join fanTest060 fanTest061) (join fanTest062 fanTest063))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan048
