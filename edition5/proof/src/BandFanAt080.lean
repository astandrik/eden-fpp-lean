import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest080_ok : fansCheck 80 1 = true := by decide +kernel

private theorem fanTest080 : Range (fun t ↦ fan t = true) 80 81 :=
  fans_sound (start := 80) (n := 1) fanTest080_ok

private theorem fanTest081_ok : fansCheck 81 1 = true := by decide +kernel

private theorem fanTest081 : Range (fun t ↦ fan t = true) 81 82 :=
  fans_sound (start := 81) (n := 1) fanTest081_ok

private theorem fanTest082_ok : fansCheck 82 1 = true := by decide +kernel

private theorem fanTest082 : Range (fun t ↦ fan t = true) 82 83 :=
  fans_sound (start := 82) (n := 1) fanTest082_ok

private theorem fanTest083_ok : fansCheck 83 1 = true := by decide +kernel

private theorem fanTest083 : Range (fun t ↦ fan t = true) 83 84 :=
  fans_sound (start := 83) (n := 1) fanTest083_ok

private theorem fanTest084_ok : fansCheck 84 1 = true := by decide +kernel

private theorem fanTest084 : Range (fun t ↦ fan t = true) 84 85 :=
  fans_sound (start := 84) (n := 1) fanTest084_ok

private theorem fanTest085_ok : fansCheck 85 1 = true := by decide +kernel

private theorem fanTest085 : Range (fun t ↦ fan t = true) 85 86 :=
  fans_sound (start := 85) (n := 1) fanTest085_ok

private theorem fanTest086_ok : fansCheck 86 1 = true := by decide +kernel

private theorem fanTest086 : Range (fun t ↦ fan t = true) 86 87 :=
  fans_sound (start := 86) (n := 1) fanTest086_ok

private theorem fanTest087_ok : fansCheck 87 1 = true := by decide +kernel

private theorem fanTest087 : Range (fun t ↦ fan t = true) 87 88 :=
  fans_sound (start := 87) (n := 1) fanTest087_ok

private theorem fanTest088_ok : fansCheck 88 1 = true := by decide +kernel

private theorem fanTest088 : Range (fun t ↦ fan t = true) 88 89 :=
  fans_sound (start := 88) (n := 1) fanTest088_ok

private theorem fanTest089_ok : fansCheck 89 1 = true := by decide +kernel

private theorem fanTest089 : Range (fun t ↦ fan t = true) 89 90 :=
  fans_sound (start := 89) (n := 1) fanTest089_ok

private theorem fanTest090_ok : fansCheck 90 1 = true := by decide +kernel

private theorem fanTest090 : Range (fun t ↦ fan t = true) 90 91 :=
  fans_sound (start := 90) (n := 1) fanTest090_ok

private theorem fanTest091_ok : fansCheck 91 1 = true := by decide +kernel

private theorem fanTest091 : Range (fun t ↦ fan t = true) 91 92 :=
  fans_sound (start := 91) (n := 1) fanTest091_ok

private theorem fanTest092_ok : fansCheck 92 1 = true := by decide +kernel

private theorem fanTest092 : Range (fun t ↦ fan t = true) 92 93 :=
  fans_sound (start := 92) (n := 1) fanTest092_ok

private theorem fanTest093_ok : fansCheck 93 1 = true := by decide +kernel

private theorem fanTest093 : Range (fun t ↦ fan t = true) 93 94 :=
  fans_sound (start := 93) (n := 1) fanTest093_ok

private theorem fanTest094_ok : fansCheck 94 1 = true := by decide +kernel

private theorem fanTest094 : Range (fun t ↦ fan t = true) 94 95 :=
  fans_sound (start := 94) (n := 1) fanTest094_ok

private theorem fanTest095_ok : fansCheck 95 1 = true := by decide +kernel

private theorem fanTest095 : Range (fun t ↦ fan t = true) 95 96 :=
  fans_sound (start := 95) (n := 1) fanTest095_ok

theorem fanSpan080 : Range (fun t ↦ fan t = true) 80 96 :=
  (join (join (join (join fanTest080 fanTest081) (join fanTest082 fanTest083)) (join (join fanTest084 fanTest085) (join fanTest086 fanTest087))) (join (join (join fanTest088 fanTest089) (join fanTest090 fanTest091)) (join (join fanTest092 fanTest093) (join fanTest094 fanTest095))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan080
