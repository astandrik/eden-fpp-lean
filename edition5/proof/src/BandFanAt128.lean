import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest128_ok : fansCheck 128 1 = true := by decide +kernel

private theorem fanTest128 : Range (fun t ↦ fan t = true) 128 129 :=
  fans_sound (start := 128) (n := 1) fanTest128_ok

private theorem fanTest129_ok : fansCheck 129 1 = true := by decide +kernel

private theorem fanTest129 : Range (fun t ↦ fan t = true) 129 130 :=
  fans_sound (start := 129) (n := 1) fanTest129_ok

private theorem fanTest130_ok : fansCheck 130 1 = true := by decide +kernel

private theorem fanTest130 : Range (fun t ↦ fan t = true) 130 131 :=
  fans_sound (start := 130) (n := 1) fanTest130_ok

private theorem fanTest131_ok : fansCheck 131 1 = true := by decide +kernel

private theorem fanTest131 : Range (fun t ↦ fan t = true) 131 132 :=
  fans_sound (start := 131) (n := 1) fanTest131_ok

private theorem fanTest132_ok : fansCheck 132 1 = true := by decide +kernel

private theorem fanTest132 : Range (fun t ↦ fan t = true) 132 133 :=
  fans_sound (start := 132) (n := 1) fanTest132_ok

private theorem fanTest133_ok : fansCheck 133 1 = true := by decide +kernel

private theorem fanTest133 : Range (fun t ↦ fan t = true) 133 134 :=
  fans_sound (start := 133) (n := 1) fanTest133_ok

private theorem fanTest134_ok : fansCheck 134 1 = true := by decide +kernel

private theorem fanTest134 : Range (fun t ↦ fan t = true) 134 135 :=
  fans_sound (start := 134) (n := 1) fanTest134_ok

private theorem fanTest135_ok : fansCheck 135 1 = true := by decide +kernel

private theorem fanTest135 : Range (fun t ↦ fan t = true) 135 136 :=
  fans_sound (start := 135) (n := 1) fanTest135_ok

private theorem fanTest136_ok : fansCheck 136 1 = true := by decide +kernel

private theorem fanTest136 : Range (fun t ↦ fan t = true) 136 137 :=
  fans_sound (start := 136) (n := 1) fanTest136_ok

private theorem fanTest137_ok : fansCheck 137 1 = true := by decide +kernel

private theorem fanTest137 : Range (fun t ↦ fan t = true) 137 138 :=
  fans_sound (start := 137) (n := 1) fanTest137_ok

private theorem fanTest138_ok : fansCheck 138 1 = true := by decide +kernel

private theorem fanTest138 : Range (fun t ↦ fan t = true) 138 139 :=
  fans_sound (start := 138) (n := 1) fanTest138_ok

private theorem fanTest139_ok : fansCheck 139 1 = true := by decide +kernel

private theorem fanTest139 : Range (fun t ↦ fan t = true) 139 140 :=
  fans_sound (start := 139) (n := 1) fanTest139_ok

private theorem fanTest140_ok : fansCheck 140 1 = true := by decide +kernel

private theorem fanTest140 : Range (fun t ↦ fan t = true) 140 141 :=
  fans_sound (start := 140) (n := 1) fanTest140_ok

private theorem fanTest141_ok : fansCheck 141 1 = true := by decide +kernel

private theorem fanTest141 : Range (fun t ↦ fan t = true) 141 142 :=
  fans_sound (start := 141) (n := 1) fanTest141_ok

private theorem fanTest142_ok : fansCheck 142 1 = true := by decide +kernel

private theorem fanTest142 : Range (fun t ↦ fan t = true) 142 143 :=
  fans_sound (start := 142) (n := 1) fanTest142_ok

private theorem fanTest143_ok : fansCheck 143 1 = true := by decide +kernel

private theorem fanTest143 : Range (fun t ↦ fan t = true) 143 144 :=
  fans_sound (start := 143) (n := 1) fanTest143_ok

theorem fanSpan128 : Range (fun t ↦ fan t = true) 128 144 :=
  (join (join (join (join fanTest128 fanTest129) (join fanTest130 fanTest131)) (join (join fanTest132 fanTest133) (join fanTest134 fanTest135))) (join (join (join fanTest136 fanTest137) (join fanTest138 fanTest139)) (join (join fanTest140 fanTest141) (join fanTest142 fanTest143))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan128
