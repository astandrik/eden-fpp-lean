import TiltDB
import TiltImport
import Zone0351
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0703

private noncomputable def pk2812 : Packet EdenMoment.prices 2812 Bundle0351.v4 :=
  witness% EdenMoment.prices 2812 Zone351.valid4 Bundle0351.v4
private theorem check2812 : test 2812 Bundle0351.v4 (EdenMoment.prices 2812) pk2812.result = true := by decide +kernel
theorem ok2812 : Done EdenMoment.prices 2812 := ⟨Bundle0351.v4,pk2812,check2812⟩

private noncomputable def pk2813 : Packet EdenMoment.prices 2813 Bundle0351.v5 :=
  witness% EdenMoment.prices 2813 Zone351.valid5 Bundle0351.v5
private theorem check2813 : test 2813 Bundle0351.v5 (EdenMoment.prices 2813) pk2813.result = true := by decide +kernel
theorem ok2813 : Done EdenMoment.prices 2813 := ⟨Bundle0351.v5,pk2813,check2813⟩

private noncomputable def pk2814 : Packet EdenMoment.prices 2814 Bundle0351.v6 :=
  witness% EdenMoment.prices 2814 Zone351.valid6 Bundle0351.v6
private theorem check2814 : test 2814 Bundle0351.v6 (EdenMoment.prices 2814) pk2814.result = true := by decide +kernel
theorem ok2814 : Done EdenMoment.prices 2814 := ⟨Bundle0351.v6,pk2814,check2814⟩

private noncomputable def pk2815 : Packet EdenMoment.prices 2815 Bundle0351.v7 :=
  witness% EdenMoment.prices 2815 Zone351.valid7 Bundle0351.v7
private theorem check2815 : test 2815 Bundle0351.v7 (EdenMoment.prices 2815) pk2815.result = true := by decide +kernel
theorem ok2815 : Done EdenMoment.prices 2815 := ⟨Bundle0351.v7,pk2815,check2815⟩
theorem ready : Complete prices 2812 2816 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2812) (EdenMoment.single ok2813)) (EdenMoment.merge (EdenMoment.single ok2814) (EdenMoment.single ok2815)))
end TiltSeg0703
#print axioms TiltSeg0703.ready
