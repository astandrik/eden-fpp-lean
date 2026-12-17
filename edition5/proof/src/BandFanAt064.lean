import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest064_ok : fansCheck 64 1 = true := by decide +kernel

private theorem fanTest064 : Range (fun t ↦ fan t = true) 64 65 :=
  fans_sound (start := 64) (n := 1) fanTest064_ok

private theorem fanTest065_ok : fansCheck 65 1 = true := by decide +kernel

private theorem fanTest065 : Range (fun t ↦ fan t = true) 65 66 :=
  fans_sound (start := 65) (n := 1) fanTest065_ok

private theorem fanTest066_ok : fansCheck 66 1 = true := by decide +kernel

private theorem fanTest066 : Range (fun t ↦ fan t = true) 66 67 :=
  fans_sound (start := 66) (n := 1) fanTest066_ok

private theorem fanTest067_ok : fansCheck 67 1 = true := by decide +kernel

private theorem fanTest067 : Range (fun t ↦ fan t = true) 67 68 :=
  fans_sound (start := 67) (n := 1) fanTest067_ok

private theorem fanTest068_ok : fansCheck 68 1 = true := by decide +kernel

private theorem fanTest068 : Range (fun t ↦ fan t = true) 68 69 :=
  fans_sound (start := 68) (n := 1) fanTest068_ok

private theorem fanTest069_ok : fansCheck 69 1 = true := by decide +kernel

private theorem fanTest069 : Range (fun t ↦ fan t = true) 69 70 :=
  fans_sound (start := 69) (n := 1) fanTest069_ok

private theorem fanTest070_ok : fansCheck 70 1 = true := by decide +kernel

private theorem fanTest070 : Range (fun t ↦ fan t = true) 70 71 :=
  fans_sound (start := 70) (n := 1) fanTest070_ok

private theorem fanTest071_ok : fansCheck 71 1 = true := by decide +kernel

private theorem fanTest071 : Range (fun t ↦ fan t = true) 71 72 :=
  fans_sound (start := 71) (n := 1) fanTest071_ok

private theorem fanTest072_ok : fansCheck 72 1 = true := by decide +kernel

private theorem fanTest072 : Range (fun t ↦ fan t = true) 72 73 :=
  fans_sound (start := 72) (n := 1) fanTest072_ok

private theorem fanTest073_ok : fansCheck 73 1 = true := by decide +kernel

private theorem fanTest073 : Range (fun t ↦ fan t = true) 73 74 :=
  fans_sound (start := 73) (n := 1) fanTest073_ok

private theorem fanTest074_ok : fansCheck 74 1 = true := by decide +kernel

private theorem fanTest074 : Range (fun t ↦ fan t = true) 74 75 :=
  fans_sound (start := 74) (n := 1) fanTest074_ok

private theorem fanTest075_ok : fansCheck 75 1 = true := by decide +kernel

private theorem fanTest075 : Range (fun t ↦ fan t = true) 75 76 :=
  fans_sound (start := 75) (n := 1) fanTest075_ok

private theorem fanTest076_ok : fansCheck 76 1 = true := by decide +kernel

private theorem fanTest076 : Range (fun t ↦ fan t = true) 76 77 :=
  fans_sound (start := 76) (n := 1) fanTest076_ok

private theorem fanTest077_ok : fansCheck 77 1 = true := by decide +kernel

private theorem fanTest077 : Range (fun t ↦ fan t = true) 77 78 :=
  fans_sound (start := 77) (n := 1) fanTest077_ok

private theorem fanTest078_ok : fansCheck 78 1 = true := by decide +kernel

private theorem fanTest078 : Range (fun t ↦ fan t = true) 78 79 :=
  fans_sound (start := 78) (n := 1) fanTest078_ok

private theorem fanTest079_ok : fansCheck 79 1 = true := by decide +kernel

private theorem fanTest079 : Range (fun t ↦ fan t = true) 79 80 :=
  fans_sound (start := 79) (n := 1) fanTest079_ok

theorem fanSpan064 : Range (fun t ↦ fan t = true) 64 80 :=
  (join (join (join (join fanTest064 fanTest065) (join fanTest066 fanTest067)) (join (join fanTest068 fanTest069) (join fanTest070 fanTest071))) (join (join (join fanTest072 fanTest073) (join fanTest074 fanTest075)) (join (join fanTest076 fanTest077) (join fanTest078 fanTest079))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan064
