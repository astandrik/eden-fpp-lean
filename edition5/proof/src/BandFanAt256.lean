import BandFan

namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private theorem fanTest256_ok : fansCheck 256 1 = true := by decide +kernel

private theorem fanTest256 : Range (fun t ↦ fan t = true) 256 257 :=
  fans_sound (start := 256) (n := 1) fanTest256_ok

private theorem fanTest257_ok : fansCheck 257 1 = true := by decide +kernel

private theorem fanTest257 : Range (fun t ↦ fan t = true) 257 258 :=
  fans_sound (start := 257) (n := 1) fanTest257_ok

private theorem fanTest258_ok : fansCheck 258 1 = true := by decide +kernel

private theorem fanTest258 : Range (fun t ↦ fan t = true) 258 259 :=
  fans_sound (start := 258) (n := 1) fanTest258_ok

private theorem fanTest259_ok : fansCheck 259 1 = true := by decide +kernel

private theorem fanTest259 : Range (fun t ↦ fan t = true) 259 260 :=
  fans_sound (start := 259) (n := 1) fanTest259_ok

private theorem fanTest260_ok : fansCheck 260 1 = true := by decide +kernel

private theorem fanTest260 : Range (fun t ↦ fan t = true) 260 261 :=
  fans_sound (start := 260) (n := 1) fanTest260_ok

private theorem fanTest261_ok : fansCheck 261 1 = true := by decide +kernel

private theorem fanTest261 : Range (fun t ↦ fan t = true) 261 262 :=
  fans_sound (start := 261) (n := 1) fanTest261_ok

private theorem fanTest262_ok : fansCheck 262 1 = true := by decide +kernel

private theorem fanTest262 : Range (fun t ↦ fan t = true) 262 263 :=
  fans_sound (start := 262) (n := 1) fanTest262_ok

private theorem fanTest263_ok : fansCheck 263 1 = true := by decide +kernel

private theorem fanTest263 : Range (fun t ↦ fan t = true) 263 264 :=
  fans_sound (start := 263) (n := 1) fanTest263_ok

private theorem fanTest264_ok : fansCheck 264 1 = true := by decide +kernel

private theorem fanTest264 : Range (fun t ↦ fan t = true) 264 265 :=
  fans_sound (start := 264) (n := 1) fanTest264_ok

private theorem fanTest265_ok : fansCheck 265 1 = true := by decide +kernel

private theorem fanTest265 : Range (fun t ↦ fan t = true) 265 266 :=
  fans_sound (start := 265) (n := 1) fanTest265_ok

private theorem fanTest266_ok : fansCheck 266 1 = true := by decide +kernel

private theorem fanTest266 : Range (fun t ↦ fan t = true) 266 267 :=
  fans_sound (start := 266) (n := 1) fanTest266_ok

private theorem fanTest267_ok : fansCheck 267 1 = true := by decide +kernel

private theorem fanTest267 : Range (fun t ↦ fan t = true) 267 268 :=
  fans_sound (start := 267) (n := 1) fanTest267_ok

private theorem fanTest268_ok : fansCheck 268 1 = true := by decide +kernel

private theorem fanTest268 : Range (fun t ↦ fan t = true) 268 269 :=
  fans_sound (start := 268) (n := 1) fanTest268_ok

private theorem fanTest269_ok : fansCheck 269 1 = true := by decide +kernel

private theorem fanTest269 : Range (fun t ↦ fan t = true) 269 270 :=
  fans_sound (start := 269) (n := 1) fanTest269_ok

private theorem fanTest270_ok : fansCheck 270 1 = true := by decide +kernel

private theorem fanTest270 : Range (fun t ↦ fan t = true) 270 271 :=
  fans_sound (start := 270) (n := 1) fanTest270_ok

private theorem fanTest271_ok : fansCheck 271 1 = true := by decide +kernel

private theorem fanTest271 : Range (fun t ↦ fan t = true) 271 272 :=
  fans_sound (start := 271) (n := 1) fanTest271_ok

theorem fanSpan256 : Range (fun t ↦ fan t = true) 256 272 :=
  (join (join (join (join fanTest256 fanTest257) (join fanTest258 fanTest259)) (join (join fanTest260 fanTest261) (join fanTest262 fanTest263))) (join (join (join fanTest264 fanTest265) (join fanTest266 fanTest267)) (join (join fanTest268 fanTest269) (join fanTest270 fanTest271))))

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.fanSpan256
