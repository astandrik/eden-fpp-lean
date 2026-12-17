import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest112_ok : fansCheck 112 1 = true := by decide +kernel

private theorem fanTest112 : Range (fun t ↦ fan t = true) 112 113 :=
  fans_sound (start := 112) (n := 1) fanTest112_ok

private theorem fanTest113_ok : fansCheck 113 1 = true := by decide +kernel

private theorem fanTest113 : Range (fun t ↦ fan t = true) 113 114 :=
  fans_sound (start := 113) (n := 1) fanTest113_ok

private theorem fanTest114_ok : fansCheck 114 1 = true := by decide +kernel

private theorem fanTest114 : Range (fun t ↦ fan t = true) 114 115 :=
  fans_sound (start := 114) (n := 1) fanTest114_ok

private theorem fanTest115_ok : fansCheck 115 1 = true := by decide +kernel

private theorem fanTest115 : Range (fun t ↦ fan t = true) 115 116 :=
  fans_sound (start := 115) (n := 1) fanTest115_ok

private theorem fanTest116_ok : fansCheck 116 1 = true := by decide +kernel

private theorem fanTest116 : Range (fun t ↦ fan t = true) 116 117 :=
  fans_sound (start := 116) (n := 1) fanTest116_ok

private theorem fanTest117_ok : fansCheck 117 1 = true := by decide +kernel

private theorem fanTest117 : Range (fun t ↦ fan t = true) 117 118 :=
  fans_sound (start := 117) (n := 1) fanTest117_ok

private theorem fanTest118_ok : fansCheck 118 1 = true := by decide +kernel

private theorem fanTest118 : Range (fun t ↦ fan t = true) 118 119 :=
  fans_sound (start := 118) (n := 1) fanTest118_ok

private theorem fanTest119_ok : fansCheck 119 1 = true := by decide +kernel

private theorem fanTest119 : Range (fun t ↦ fan t = true) 119 120 :=
  fans_sound (start := 119) (n := 1) fanTest119_ok

private theorem fanTest120_ok : fansCheck 120 1 = true := by decide +kernel

private theorem fanTest120 : Range (fun t ↦ fan t = true) 120 121 :=
  fans_sound (start := 120) (n := 1) fanTest120_ok

private theorem fanTest121_ok : fansCheck 121 1 = true := by decide +kernel

private theorem fanTest121 : Range (fun t ↦ fan t = true) 121 122 :=
  fans_sound (start := 121) (n := 1) fanTest121_ok

private theorem fanTest122_ok : fansCheck 122 1 = true := by decide +kernel

private theorem fanTest122 : Range (fun t ↦ fan t = true) 122 123 :=
  fans_sound (start := 122) (n := 1) fanTest122_ok

private theorem fanTest123_ok : fansCheck 123 1 = true := by decide +kernel

private theorem fanTest123 : Range (fun t ↦ fan t = true) 123 124 :=
  fans_sound (start := 123) (n := 1) fanTest123_ok

private theorem fanTest124_ok : fansCheck 124 1 = true := by decide +kernel

private theorem fanTest124 : Range (fun t ↦ fan t = true) 124 125 :=
  fans_sound (start := 124) (n := 1) fanTest124_ok

private theorem fanTest125_ok : fansCheck 125 1 = true := by decide +kernel

private theorem fanTest125 : Range (fun t ↦ fan t = true) 125 126 :=
  fans_sound (start := 125) (n := 1) fanTest125_ok

private theorem fanTest126_ok : fansCheck 126 1 = true := by decide +kernel

private theorem fanTest126 : Range (fun t ↦ fan t = true) 126 127 :=
  fans_sound (start := 126) (n := 1) fanTest126_ok

private theorem fanTest127_ok : fansCheck 127 1 = true := by decide +kernel

private theorem fanTest127 : Range (fun t ↦ fan t = true) 127 128 :=
  fans_sound (start := 127) (n := 1) fanTest127_ok

theorem fanSpan112 : Range (fun t ↦ fan t = true) 112 128 :=
  (join (join (join (join fanTest112 fanTest113) (join fanTest114 fanTest115)) (join (join fanTest116 fanTest117) (join fanTest118 fanTest119))) (join (join (join fanTest120 fanTest121) (join fanTest122 fanTest123)) (join (join fanTest124 fanTest125) (join fanTest126 fanTest127))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan112
