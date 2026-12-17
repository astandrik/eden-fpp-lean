import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest016_ok : fansCheck 16 1 = true := by decide +kernel

private theorem fanTest016 : Range (fun t ↦ fan t = true) 16 17 :=
  fans_sound (start := 16) (n := 1) fanTest016_ok

private theorem fanTest017_ok : fansCheck 17 1 = true := by decide +kernel

private theorem fanTest017 : Range (fun t ↦ fan t = true) 17 18 :=
  fans_sound (start := 17) (n := 1) fanTest017_ok

private theorem fanTest018_ok : fansCheck 18 1 = true := by decide +kernel

private theorem fanTest018 : Range (fun t ↦ fan t = true) 18 19 :=
  fans_sound (start := 18) (n := 1) fanTest018_ok

private theorem fanTest019_ok : fansCheck 19 1 = true := by decide +kernel

private theorem fanTest019 : Range (fun t ↦ fan t = true) 19 20 :=
  fans_sound (start := 19) (n := 1) fanTest019_ok

private theorem fanTest020_ok : fansCheck 20 1 = true := by decide +kernel

private theorem fanTest020 : Range (fun t ↦ fan t = true) 20 21 :=
  fans_sound (start := 20) (n := 1) fanTest020_ok

private theorem fanTest021_ok : fansCheck 21 1 = true := by decide +kernel

private theorem fanTest021 : Range (fun t ↦ fan t = true) 21 22 :=
  fans_sound (start := 21) (n := 1) fanTest021_ok

private theorem fanTest022_ok : fansCheck 22 1 = true := by decide +kernel

private theorem fanTest022 : Range (fun t ↦ fan t = true) 22 23 :=
  fans_sound (start := 22) (n := 1) fanTest022_ok

private theorem fanTest023_ok : fansCheck 23 1 = true := by decide +kernel

private theorem fanTest023 : Range (fun t ↦ fan t = true) 23 24 :=
  fans_sound (start := 23) (n := 1) fanTest023_ok

private theorem fanTest024_ok : fansCheck 24 1 = true := by decide +kernel

private theorem fanTest024 : Range (fun t ↦ fan t = true) 24 25 :=
  fans_sound (start := 24) (n := 1) fanTest024_ok

private theorem fanTest025_ok : fansCheck 25 1 = true := by decide +kernel

private theorem fanTest025 : Range (fun t ↦ fan t = true) 25 26 :=
  fans_sound (start := 25) (n := 1) fanTest025_ok

private theorem fanTest026_ok : fansCheck 26 1 = true := by decide +kernel

private theorem fanTest026 : Range (fun t ↦ fan t = true) 26 27 :=
  fans_sound (start := 26) (n := 1) fanTest026_ok

private theorem fanTest027_ok : fansCheck 27 1 = true := by decide +kernel

private theorem fanTest027 : Range (fun t ↦ fan t = true) 27 28 :=
  fans_sound (start := 27) (n := 1) fanTest027_ok

private theorem fanTest028_ok : fansCheck 28 1 = true := by decide +kernel

private theorem fanTest028 : Range (fun t ↦ fan t = true) 28 29 :=
  fans_sound (start := 28) (n := 1) fanTest028_ok

private theorem fanTest029_ok : fansCheck 29 1 = true := by decide +kernel

private theorem fanTest029 : Range (fun t ↦ fan t = true) 29 30 :=
  fans_sound (start := 29) (n := 1) fanTest029_ok

private theorem fanTest030_ok : fansCheck 30 1 = true := by decide +kernel

private theorem fanTest030 : Range (fun t ↦ fan t = true) 30 31 :=
  fans_sound (start := 30) (n := 1) fanTest030_ok

private theorem fanTest031_ok : fansCheck 31 1 = true := by decide +kernel

private theorem fanTest031 : Range (fun t ↦ fan t = true) 31 32 :=
  fans_sound (start := 31) (n := 1) fanTest031_ok

theorem fanSpan016 : Range (fun t ↦ fan t = true) 16 32 :=
  (join (join (join (join fanTest016 fanTest017) (join fanTest018 fanTest019)) (join (join fanTest020 fanTest021) (join fanTest022 fanTest023))) (join (join (join fanTest024 fanTest025) (join fanTest026 fanTest027)) (join (join fanTest028 fanTest029) (join fanTest030 fanTest031))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan016
