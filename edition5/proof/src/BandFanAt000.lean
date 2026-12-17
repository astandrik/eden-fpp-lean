import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest000_ok : fansCheck 0 1 = true := by decide +kernel

private theorem fanTest000 : Range (fun t ↦ fan t = true) 0 1 :=
  fans_sound (start := 0) (n := 1) fanTest000_ok

private theorem fanTest001_ok : fansCheck 1 1 = true := by decide +kernel

private theorem fanTest001 : Range (fun t ↦ fan t = true) 1 2 :=
  fans_sound (start := 1) (n := 1) fanTest001_ok

private theorem fanTest002_ok : fansCheck 2 1 = true := by decide +kernel

private theorem fanTest002 : Range (fun t ↦ fan t = true) 2 3 :=
  fans_sound (start := 2) (n := 1) fanTest002_ok

private theorem fanTest003_ok : fansCheck 3 1 = true := by decide +kernel

private theorem fanTest003 : Range (fun t ↦ fan t = true) 3 4 :=
  fans_sound (start := 3) (n := 1) fanTest003_ok

private theorem fanTest004_ok : fansCheck 4 1 = true := by decide +kernel

private theorem fanTest004 : Range (fun t ↦ fan t = true) 4 5 :=
  fans_sound (start := 4) (n := 1) fanTest004_ok

private theorem fanTest005_ok : fansCheck 5 1 = true := by decide +kernel

private theorem fanTest005 : Range (fun t ↦ fan t = true) 5 6 :=
  fans_sound (start := 5) (n := 1) fanTest005_ok

private theorem fanTest006_ok : fansCheck 6 1 = true := by decide +kernel

private theorem fanTest006 : Range (fun t ↦ fan t = true) 6 7 :=
  fans_sound (start := 6) (n := 1) fanTest006_ok

private theorem fanTest007_ok : fansCheck 7 1 = true := by decide +kernel

private theorem fanTest007 : Range (fun t ↦ fan t = true) 7 8 :=
  fans_sound (start := 7) (n := 1) fanTest007_ok

private theorem fanTest008_ok : fansCheck 8 1 = true := by decide +kernel

private theorem fanTest008 : Range (fun t ↦ fan t = true) 8 9 :=
  fans_sound (start := 8) (n := 1) fanTest008_ok

private theorem fanTest009_ok : fansCheck 9 1 = true := by decide +kernel

private theorem fanTest009 : Range (fun t ↦ fan t = true) 9 10 :=
  fans_sound (start := 9) (n := 1) fanTest009_ok

private theorem fanTest010_ok : fansCheck 10 1 = true := by decide +kernel

private theorem fanTest010 : Range (fun t ↦ fan t = true) 10 11 :=
  fans_sound (start := 10) (n := 1) fanTest010_ok

private theorem fanTest011_ok : fansCheck 11 1 = true := by decide +kernel

private theorem fanTest011 : Range (fun t ↦ fan t = true) 11 12 :=
  fans_sound (start := 11) (n := 1) fanTest011_ok

private theorem fanTest012_ok : fansCheck 12 1 = true := by decide +kernel

private theorem fanTest012 : Range (fun t ↦ fan t = true) 12 13 :=
  fans_sound (start := 12) (n := 1) fanTest012_ok

private theorem fanTest013_ok : fansCheck 13 1 = true := by decide +kernel

private theorem fanTest013 : Range (fun t ↦ fan t = true) 13 14 :=
  fans_sound (start := 13) (n := 1) fanTest013_ok

private theorem fanTest014_ok : fansCheck 14 1 = true := by decide +kernel

private theorem fanTest014 : Range (fun t ↦ fan t = true) 14 15 :=
  fans_sound (start := 14) (n := 1) fanTest014_ok

private theorem fanTest015_ok : fansCheck 15 1 = true := by decide +kernel

private theorem fanTest015 : Range (fun t ↦ fan t = true) 15 16 :=
  fans_sound (start := 15) (n := 1) fanTest015_ok

theorem fanSpan000 : Range (fun t ↦ fan t = true) 0 16 :=
  (join (join (join (join fanTest000 fanTest001) (join fanTest002 fanTest003)) (join (join fanTest004 fanTest005) (join fanTest006 fanTest007))) (join (join (join fanTest008 fanTest009) (join fanTest010 fanTest011)) (join (join fanTest012 fanTest013) (join fanTest014 fanTest015))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan000
