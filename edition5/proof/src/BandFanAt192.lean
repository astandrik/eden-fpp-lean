import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest192_ok : fansCheck 192 1 = true := by decide +kernel

private theorem fanTest192 : Range (fun t ↦ fan t = true) 192 193 :=
  fans_sound (start := 192) (n := 1) fanTest192_ok

private theorem fanTest193_ok : fansCheck 193 1 = true := by decide +kernel

private theorem fanTest193 : Range (fun t ↦ fan t = true) 193 194 :=
  fans_sound (start := 193) (n := 1) fanTest193_ok

private theorem fanTest194_ok : fansCheck 194 1 = true := by decide +kernel

private theorem fanTest194 : Range (fun t ↦ fan t = true) 194 195 :=
  fans_sound (start := 194) (n := 1) fanTest194_ok

private theorem fanTest195_ok : fansCheck 195 1 = true := by decide +kernel

private theorem fanTest195 : Range (fun t ↦ fan t = true) 195 196 :=
  fans_sound (start := 195) (n := 1) fanTest195_ok

private theorem fanTest196_ok : fansCheck 196 1 = true := by decide +kernel

private theorem fanTest196 : Range (fun t ↦ fan t = true) 196 197 :=
  fans_sound (start := 196) (n := 1) fanTest196_ok

private theorem fanTest197_ok : fansCheck 197 1 = true := by decide +kernel

private theorem fanTest197 : Range (fun t ↦ fan t = true) 197 198 :=
  fans_sound (start := 197) (n := 1) fanTest197_ok

private theorem fanTest198_ok : fansCheck 198 1 = true := by decide +kernel

private theorem fanTest198 : Range (fun t ↦ fan t = true) 198 199 :=
  fans_sound (start := 198) (n := 1) fanTest198_ok

private theorem fanTest199_ok : fansCheck 199 1 = true := by decide +kernel

private theorem fanTest199 : Range (fun t ↦ fan t = true) 199 200 :=
  fans_sound (start := 199) (n := 1) fanTest199_ok

private theorem fanTest200_ok : fansCheck 200 1 = true := by decide +kernel

private theorem fanTest200 : Range (fun t ↦ fan t = true) 200 201 :=
  fans_sound (start := 200) (n := 1) fanTest200_ok

private theorem fanTest201_ok : fansCheck 201 1 = true := by decide +kernel

private theorem fanTest201 : Range (fun t ↦ fan t = true) 201 202 :=
  fans_sound (start := 201) (n := 1) fanTest201_ok

private theorem fanTest202_ok : fansCheck 202 1 = true := by decide +kernel

private theorem fanTest202 : Range (fun t ↦ fan t = true) 202 203 :=
  fans_sound (start := 202) (n := 1) fanTest202_ok

private theorem fanTest203_ok : fansCheck 203 1 = true := by decide +kernel

private theorem fanTest203 : Range (fun t ↦ fan t = true) 203 204 :=
  fans_sound (start := 203) (n := 1) fanTest203_ok

private theorem fanTest204_ok : fansCheck 204 1 = true := by decide +kernel

private theorem fanTest204 : Range (fun t ↦ fan t = true) 204 205 :=
  fans_sound (start := 204) (n := 1) fanTest204_ok

private theorem fanTest205_ok : fansCheck 205 1 = true := by decide +kernel

private theorem fanTest205 : Range (fun t ↦ fan t = true) 205 206 :=
  fans_sound (start := 205) (n := 1) fanTest205_ok

private theorem fanTest206_ok : fansCheck 206 1 = true := by decide +kernel

private theorem fanTest206 : Range (fun t ↦ fan t = true) 206 207 :=
  fans_sound (start := 206) (n := 1) fanTest206_ok

private theorem fanTest207_ok : fansCheck 207 1 = true := by decide +kernel

private theorem fanTest207 : Range (fun t ↦ fan t = true) 207 208 :=
  fans_sound (start := 207) (n := 1) fanTest207_ok

theorem fanSpan192 : Range (fun t ↦ fan t = true) 192 208 :=
  (join (join (join (join fanTest192 fanTest193) (join fanTest194 fanTest195)) (join (join fanTest196 fanTest197) (join fanTest198 fanTest199))) (join (join (join fanTest200 fanTest201) (join fanTest202 fanTest203)) (join (join fanTest204 fanTest205) (join fanTest206 fanTest207))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan192
