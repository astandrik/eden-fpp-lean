import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest144_ok : fansCheck 144 1 = true := by decide +kernel

private theorem fanTest144 : Range (fun t ↦ fan t = true) 144 145 :=
  fans_sound (start := 144) (n := 1) fanTest144_ok

private theorem fanTest145_ok : fansCheck 145 1 = true := by decide +kernel

private theorem fanTest145 : Range (fun t ↦ fan t = true) 145 146 :=
  fans_sound (start := 145) (n := 1) fanTest145_ok

private theorem fanTest146_ok : fansCheck 146 1 = true := by decide +kernel

private theorem fanTest146 : Range (fun t ↦ fan t = true) 146 147 :=
  fans_sound (start := 146) (n := 1) fanTest146_ok

private theorem fanTest147_ok : fansCheck 147 1 = true := by decide +kernel

private theorem fanTest147 : Range (fun t ↦ fan t = true) 147 148 :=
  fans_sound (start := 147) (n := 1) fanTest147_ok

private theorem fanTest148_ok : fansCheck 148 1 = true := by decide +kernel

private theorem fanTest148 : Range (fun t ↦ fan t = true) 148 149 :=
  fans_sound (start := 148) (n := 1) fanTest148_ok

private theorem fanTest149_ok : fansCheck 149 1 = true := by decide +kernel

private theorem fanTest149 : Range (fun t ↦ fan t = true) 149 150 :=
  fans_sound (start := 149) (n := 1) fanTest149_ok

private theorem fanTest150_ok : fansCheck 150 1 = true := by decide +kernel

private theorem fanTest150 : Range (fun t ↦ fan t = true) 150 151 :=
  fans_sound (start := 150) (n := 1) fanTest150_ok

private theorem fanTest151_ok : fansCheck 151 1 = true := by decide +kernel

private theorem fanTest151 : Range (fun t ↦ fan t = true) 151 152 :=
  fans_sound (start := 151) (n := 1) fanTest151_ok

private theorem fanTest152_ok : fansCheck 152 1 = true := by decide +kernel

private theorem fanTest152 : Range (fun t ↦ fan t = true) 152 153 :=
  fans_sound (start := 152) (n := 1) fanTest152_ok

private theorem fanTest153_ok : fansCheck 153 1 = true := by decide +kernel

private theorem fanTest153 : Range (fun t ↦ fan t = true) 153 154 :=
  fans_sound (start := 153) (n := 1) fanTest153_ok

private theorem fanTest154_ok : fansCheck 154 1 = true := by decide +kernel

private theorem fanTest154 : Range (fun t ↦ fan t = true) 154 155 :=
  fans_sound (start := 154) (n := 1) fanTest154_ok

private theorem fanTest155_ok : fansCheck 155 1 = true := by decide +kernel

private theorem fanTest155 : Range (fun t ↦ fan t = true) 155 156 :=
  fans_sound (start := 155) (n := 1) fanTest155_ok

private theorem fanTest156_ok : fansCheck 156 1 = true := by decide +kernel

private theorem fanTest156 : Range (fun t ↦ fan t = true) 156 157 :=
  fans_sound (start := 156) (n := 1) fanTest156_ok

private theorem fanTest157_ok : fansCheck 157 1 = true := by decide +kernel

private theorem fanTest157 : Range (fun t ↦ fan t = true) 157 158 :=
  fans_sound (start := 157) (n := 1) fanTest157_ok

private theorem fanTest158_ok : fansCheck 158 1 = true := by decide +kernel

private theorem fanTest158 : Range (fun t ↦ fan t = true) 158 159 :=
  fans_sound (start := 158) (n := 1) fanTest158_ok

private theorem fanTest159_ok : fansCheck 159 1 = true := by decide +kernel

private theorem fanTest159 : Range (fun t ↦ fan t = true) 159 160 :=
  fans_sound (start := 159) (n := 1) fanTest159_ok

theorem fanSpan144 : Range (fun t ↦ fan t = true) 144 160 :=
  (join (join (join (join fanTest144 fanTest145) (join fanTest146 fanTest147)) (join (join fanTest148 fanTest149) (join fanTest150 fanTest151))) (join (join (join fanTest152 fanTest153) (join fanTest154 fanTest155)) (join (join fanTest156 fanTest157) (join fanTest158 fanTest159))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan144
