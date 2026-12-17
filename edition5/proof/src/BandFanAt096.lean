import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest096_ok : fansCheck 96 1 = true := by decide +kernel

private theorem fanTest096 : Range (fun t ↦ fan t = true) 96 97 :=
  fans_sound (start := 96) (n := 1) fanTest096_ok

private theorem fanTest097_ok : fansCheck 97 1 = true := by decide +kernel

private theorem fanTest097 : Range (fun t ↦ fan t = true) 97 98 :=
  fans_sound (start := 97) (n := 1) fanTest097_ok

private theorem fanTest098_ok : fansCheck 98 1 = true := by decide +kernel

private theorem fanTest098 : Range (fun t ↦ fan t = true) 98 99 :=
  fans_sound (start := 98) (n := 1) fanTest098_ok

private theorem fanTest099_ok : fansCheck 99 1 = true := by decide +kernel

private theorem fanTest099 : Range (fun t ↦ fan t = true) 99 100 :=
  fans_sound (start := 99) (n := 1) fanTest099_ok

private theorem fanTest100_ok : fansCheck 100 1 = true := by decide +kernel

private theorem fanTest100 : Range (fun t ↦ fan t = true) 100 101 :=
  fans_sound (start := 100) (n := 1) fanTest100_ok

private theorem fanTest101_ok : fansCheck 101 1 = true := by decide +kernel

private theorem fanTest101 : Range (fun t ↦ fan t = true) 101 102 :=
  fans_sound (start := 101) (n := 1) fanTest101_ok

private theorem fanTest102_ok : fansCheck 102 1 = true := by decide +kernel

private theorem fanTest102 : Range (fun t ↦ fan t = true) 102 103 :=
  fans_sound (start := 102) (n := 1) fanTest102_ok

private theorem fanTest103_ok : fansCheck 103 1 = true := by decide +kernel

private theorem fanTest103 : Range (fun t ↦ fan t = true) 103 104 :=
  fans_sound (start := 103) (n := 1) fanTest103_ok

private theorem fanTest104_ok : fansCheck 104 1 = true := by decide +kernel

private theorem fanTest104 : Range (fun t ↦ fan t = true) 104 105 :=
  fans_sound (start := 104) (n := 1) fanTest104_ok

private theorem fanTest105_ok : fansCheck 105 1 = true := by decide +kernel

private theorem fanTest105 : Range (fun t ↦ fan t = true) 105 106 :=
  fans_sound (start := 105) (n := 1) fanTest105_ok

private theorem fanTest106_ok : fansCheck 106 1 = true := by decide +kernel

private theorem fanTest106 : Range (fun t ↦ fan t = true) 106 107 :=
  fans_sound (start := 106) (n := 1) fanTest106_ok

private theorem fanTest107_ok : fansCheck 107 1 = true := by decide +kernel

private theorem fanTest107 : Range (fun t ↦ fan t = true) 107 108 :=
  fans_sound (start := 107) (n := 1) fanTest107_ok

private theorem fanTest108_ok : fansCheck 108 1 = true := by decide +kernel

private theorem fanTest108 : Range (fun t ↦ fan t = true) 108 109 :=
  fans_sound (start := 108) (n := 1) fanTest108_ok

private theorem fanTest109_ok : fansCheck 109 1 = true := by decide +kernel

private theorem fanTest109 : Range (fun t ↦ fan t = true) 109 110 :=
  fans_sound (start := 109) (n := 1) fanTest109_ok

private theorem fanTest110_ok : fansCheck 110 1 = true := by decide +kernel

private theorem fanTest110 : Range (fun t ↦ fan t = true) 110 111 :=
  fans_sound (start := 110) (n := 1) fanTest110_ok

private theorem fanTest111_ok : fansCheck 111 1 = true := by decide +kernel

private theorem fanTest111 : Range (fun t ↦ fan t = true) 111 112 :=
  fans_sound (start := 111) (n := 1) fanTest111_ok

theorem fanSpan096 : Range (fun t ↦ fan t = true) 96 112 :=
  (join (join (join (join fanTest096 fanTest097) (join fanTest098 fanTest099)) (join (join fanTest100 fanTest101) (join fanTest102 fanTest103))) (join (join (join fanTest104 fanTest105) (join fanTest106 fanTest107)) (join (join fanTest108 fanTest109) (join fanTest110 fanTest111))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan096
