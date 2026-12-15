import TiltDB
import TiltImport
import Zone0346
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0692

private noncomputable def pk2768 : Packet EdenMoment.prices 2768 Bundle0346.v0 :=
  witness% EdenMoment.prices 2768 Zone346.valid0 Bundle0346.v0
private theorem check2768 : test 2768 Bundle0346.v0 (EdenMoment.prices 2768) pk2768.result = true := by decide +kernel
theorem ok2768 : Done EdenMoment.prices 2768 := ⟨Bundle0346.v0,pk2768,check2768⟩

private noncomputable def pk2769 : Packet EdenMoment.prices 2769 Bundle0346.v1 :=
  witness% EdenMoment.prices 2769 Zone346.valid1 Bundle0346.v1
private theorem check2769 : test 2769 Bundle0346.v1 (EdenMoment.prices 2769) pk2769.result = true := by decide +kernel
theorem ok2769 : Done EdenMoment.prices 2769 := ⟨Bundle0346.v1,pk2769,check2769⟩

private noncomputable def pk2770 : Packet EdenMoment.prices 2770 Bundle0346.v2 :=
  witness% EdenMoment.prices 2770 Zone346.valid2 Bundle0346.v2
private theorem check2770 : test 2770 Bundle0346.v2 (EdenMoment.prices 2770) pk2770.result = true := by decide +kernel
theorem ok2770 : Done EdenMoment.prices 2770 := ⟨Bundle0346.v2,pk2770,check2770⟩

private noncomputable def pk2771 : Packet EdenMoment.prices 2771 Bundle0346.v3 :=
  witness% EdenMoment.prices 2771 Zone346.valid3 Bundle0346.v3
private theorem check2771 : test 2771 Bundle0346.v3 (EdenMoment.prices 2771) pk2771.result = true := by decide +kernel
theorem ok2771 : Done EdenMoment.prices 2771 := ⟨Bundle0346.v3,pk2771,check2771⟩
theorem ready : Complete prices 2768 2772 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2768) (EdenMoment.single ok2769)) (EdenMoment.merge (EdenMoment.single ok2770) (EdenMoment.single ok2771)))
end TiltSeg0692
#print axioms TiltSeg0692.ready
