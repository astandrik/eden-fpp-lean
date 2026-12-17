import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest176_ok : fansCheck 176 1 = true := by decide +kernel

private theorem fanTest176 : Range (fun t ↦ fan t = true) 176 177 :=
  fans_sound (start := 176) (n := 1) fanTest176_ok

private theorem fanTest177_ok : fansCheck 177 1 = true := by decide +kernel

private theorem fanTest177 : Range (fun t ↦ fan t = true) 177 178 :=
  fans_sound (start := 177) (n := 1) fanTest177_ok

private theorem fanTest178_ok : fansCheck 178 1 = true := by decide +kernel

private theorem fanTest178 : Range (fun t ↦ fan t = true) 178 179 :=
  fans_sound (start := 178) (n := 1) fanTest178_ok

private theorem fanTest179_ok : fansCheck 179 1 = true := by decide +kernel

private theorem fanTest179 : Range (fun t ↦ fan t = true) 179 180 :=
  fans_sound (start := 179) (n := 1) fanTest179_ok

private theorem fanTest180_ok : fansCheck 180 1 = true := by decide +kernel

private theorem fanTest180 : Range (fun t ↦ fan t = true) 180 181 :=
  fans_sound (start := 180) (n := 1) fanTest180_ok

private theorem fanTest181_ok : fansCheck 181 1 = true := by decide +kernel

private theorem fanTest181 : Range (fun t ↦ fan t = true) 181 182 :=
  fans_sound (start := 181) (n := 1) fanTest181_ok

private theorem fanTest182_ok : fansCheck 182 1 = true := by decide +kernel

private theorem fanTest182 : Range (fun t ↦ fan t = true) 182 183 :=
  fans_sound (start := 182) (n := 1) fanTest182_ok

private theorem fanTest183_ok : fansCheck 183 1 = true := by decide +kernel

private theorem fanTest183 : Range (fun t ↦ fan t = true) 183 184 :=
  fans_sound (start := 183) (n := 1) fanTest183_ok

private theorem fanTest184_ok : fansCheck 184 1 = true := by decide +kernel

private theorem fanTest184 : Range (fun t ↦ fan t = true) 184 185 :=
  fans_sound (start := 184) (n := 1) fanTest184_ok

private theorem fanTest185_ok : fansCheck 185 1 = true := by decide +kernel

private theorem fanTest185 : Range (fun t ↦ fan t = true) 185 186 :=
  fans_sound (start := 185) (n := 1) fanTest185_ok

private theorem fanTest186_ok : fansCheck 186 1 = true := by decide +kernel

private theorem fanTest186 : Range (fun t ↦ fan t = true) 186 187 :=
  fans_sound (start := 186) (n := 1) fanTest186_ok

private theorem fanTest187_ok : fansCheck 187 1 = true := by decide +kernel

private theorem fanTest187 : Range (fun t ↦ fan t = true) 187 188 :=
  fans_sound (start := 187) (n := 1) fanTest187_ok

private theorem fanTest188_ok : fansCheck 188 1 = true := by decide +kernel

private theorem fanTest188 : Range (fun t ↦ fan t = true) 188 189 :=
  fans_sound (start := 188) (n := 1) fanTest188_ok

private theorem fanTest189_ok : fansCheck 189 1 = true := by decide +kernel

private theorem fanTest189 : Range (fun t ↦ fan t = true) 189 190 :=
  fans_sound (start := 189) (n := 1) fanTest189_ok

private theorem fanTest190_ok : fansCheck 190 1 = true := by decide +kernel

private theorem fanTest190 : Range (fun t ↦ fan t = true) 190 191 :=
  fans_sound (start := 190) (n := 1) fanTest190_ok

private theorem fanTest191_ok : fansCheck 191 1 = true := by decide +kernel

private theorem fanTest191 : Range (fun t ↦ fan t = true) 191 192 :=
  fans_sound (start := 191) (n := 1) fanTest191_ok

theorem fanSpan176 : Range (fun t ↦ fan t = true) 176 192 :=
  (join (join (join (join fanTest176 fanTest177) (join fanTest178 fanTest179)) (join (join fanTest180 fanTest181) (join fanTest182 fanTest183))) (join (join (join fanTest184 fanTest185) (join fanTest186 fanTest187)) (join (join fanTest188 fanTest189) (join fanTest190 fanTest191))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan176
