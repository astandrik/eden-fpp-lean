import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest160_ok : fansCheck 160 1 = true := by decide +kernel

private theorem fanTest160 : Range (fun t ↦ fan t = true) 160 161 :=
  fans_sound (start := 160) (n := 1) fanTest160_ok

private theorem fanTest161_ok : fansCheck 161 1 = true := by decide +kernel

private theorem fanTest161 : Range (fun t ↦ fan t = true) 161 162 :=
  fans_sound (start := 161) (n := 1) fanTest161_ok

private theorem fanTest162_ok : fansCheck 162 1 = true := by decide +kernel

private theorem fanTest162 : Range (fun t ↦ fan t = true) 162 163 :=
  fans_sound (start := 162) (n := 1) fanTest162_ok

private theorem fanTest163_ok : fansCheck 163 1 = true := by decide +kernel

private theorem fanTest163 : Range (fun t ↦ fan t = true) 163 164 :=
  fans_sound (start := 163) (n := 1) fanTest163_ok

private theorem fanTest164_ok : fansCheck 164 1 = true := by decide +kernel

private theorem fanTest164 : Range (fun t ↦ fan t = true) 164 165 :=
  fans_sound (start := 164) (n := 1) fanTest164_ok

private theorem fanTest165_ok : fansCheck 165 1 = true := by decide +kernel

private theorem fanTest165 : Range (fun t ↦ fan t = true) 165 166 :=
  fans_sound (start := 165) (n := 1) fanTest165_ok

private theorem fanTest166_ok : fansCheck 166 1 = true := by decide +kernel

private theorem fanTest166 : Range (fun t ↦ fan t = true) 166 167 :=
  fans_sound (start := 166) (n := 1) fanTest166_ok

private theorem fanTest167_ok : fansCheck 167 1 = true := by decide +kernel

private theorem fanTest167 : Range (fun t ↦ fan t = true) 167 168 :=
  fans_sound (start := 167) (n := 1) fanTest167_ok

private theorem fanTest168_ok : fansCheck 168 1 = true := by decide +kernel

private theorem fanTest168 : Range (fun t ↦ fan t = true) 168 169 :=
  fans_sound (start := 168) (n := 1) fanTest168_ok

private theorem fanTest169_ok : fansCheck 169 1 = true := by decide +kernel

private theorem fanTest169 : Range (fun t ↦ fan t = true) 169 170 :=
  fans_sound (start := 169) (n := 1) fanTest169_ok

private theorem fanTest170_ok : fansCheck 170 1 = true := by decide +kernel

private theorem fanTest170 : Range (fun t ↦ fan t = true) 170 171 :=
  fans_sound (start := 170) (n := 1) fanTest170_ok

private theorem fanTest171_ok : fansCheck 171 1 = true := by decide +kernel

private theorem fanTest171 : Range (fun t ↦ fan t = true) 171 172 :=
  fans_sound (start := 171) (n := 1) fanTest171_ok

private theorem fanTest172_ok : fansCheck 172 1 = true := by decide +kernel

private theorem fanTest172 : Range (fun t ↦ fan t = true) 172 173 :=
  fans_sound (start := 172) (n := 1) fanTest172_ok

private theorem fanTest173_ok : fansCheck 173 1 = true := by decide +kernel

private theorem fanTest173 : Range (fun t ↦ fan t = true) 173 174 :=
  fans_sound (start := 173) (n := 1) fanTest173_ok

private theorem fanTest174_ok : fansCheck 174 1 = true := by decide +kernel

private theorem fanTest174 : Range (fun t ↦ fan t = true) 174 175 :=
  fans_sound (start := 174) (n := 1) fanTest174_ok

private theorem fanTest175_ok : fansCheck 175 1 = true := by decide +kernel

private theorem fanTest175 : Range (fun t ↦ fan t = true) 175 176 :=
  fans_sound (start := 175) (n := 1) fanTest175_ok

theorem fanSpan160 : Range (fun t ↦ fan t = true) 160 176 :=
  (join (join (join (join fanTest160 fanTest161) (join fanTest162 fanTest163)) (join (join fanTest164 fanTest165) (join fanTest166 fanTest167))) (join (join (join fanTest168 fanTest169) (join fanTest170 fanTest171)) (join (join fanTest172 fanTest173) (join fanTest174 fanTest175))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan160
