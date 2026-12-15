import TiltDB
import TiltImport
import Zone0351
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0702

private noncomputable def pk2808 : Packet EdenMoment.prices 2808 Bundle0351.v0 :=
  witness% EdenMoment.prices 2808 Zone351.valid0 Bundle0351.v0
private theorem check2808 : test 2808 Bundle0351.v0 (EdenMoment.prices 2808) pk2808.result = true := by decide +kernel
theorem ok2808 : Done EdenMoment.prices 2808 := ⟨Bundle0351.v0,pk2808,check2808⟩

private noncomputable def pk2809 : Packet EdenMoment.prices 2809 Bundle0351.v1 :=
  witness% EdenMoment.prices 2809 Zone351.valid1 Bundle0351.v1
private theorem check2809 : test 2809 Bundle0351.v1 (EdenMoment.prices 2809) pk2809.result = true := by decide +kernel
theorem ok2809 : Done EdenMoment.prices 2809 := ⟨Bundle0351.v1,pk2809,check2809⟩

private noncomputable def pk2810 : Packet EdenMoment.prices 2810 Bundle0351.v2 :=
  witness% EdenMoment.prices 2810 Zone351.valid2 Bundle0351.v2
private theorem check2810 : test 2810 Bundle0351.v2 (EdenMoment.prices 2810) pk2810.result = true := by decide +kernel
theorem ok2810 : Done EdenMoment.prices 2810 := ⟨Bundle0351.v2,pk2810,check2810⟩

private noncomputable def pk2811 : Packet EdenMoment.prices 2811 Bundle0351.v3 :=
  witness% EdenMoment.prices 2811 Zone351.valid3 Bundle0351.v3
private theorem check2811 : test 2811 Bundle0351.v3 (EdenMoment.prices 2811) pk2811.result = true := by decide +kernel
theorem ok2811 : Done EdenMoment.prices 2811 := ⟨Bundle0351.v3,pk2811,check2811⟩
theorem ready : Complete prices 2808 2812 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2808) (EdenMoment.single ok2809)) (EdenMoment.merge (EdenMoment.single ok2810) (EdenMoment.single ok2811)))
end TiltSeg0702
#print axioms TiltSeg0702.ready
