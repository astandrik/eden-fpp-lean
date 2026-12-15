import TiltDB
import TiltImport
import Zone0302
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0604

private noncomputable def pk2416 : Packet EdenMoment.prices 2416 Bundle0302.v0 :=
  witness% EdenMoment.prices 2416 Zone302.valid0 Bundle0302.v0
private theorem check2416 : test 2416 Bundle0302.v0 (EdenMoment.prices 2416) pk2416.result = true := by decide +kernel
theorem ok2416 : Done EdenMoment.prices 2416 := ⟨Bundle0302.v0,pk2416,check2416⟩

private noncomputable def pk2417 : Packet EdenMoment.prices 2417 Bundle0302.v1 :=
  witness% EdenMoment.prices 2417 Zone302.valid1 Bundle0302.v1
private theorem check2417 : test 2417 Bundle0302.v1 (EdenMoment.prices 2417) pk2417.result = true := by decide +kernel
theorem ok2417 : Done EdenMoment.prices 2417 := ⟨Bundle0302.v1,pk2417,check2417⟩

private noncomputable def pk2418 : Packet EdenMoment.prices 2418 Bundle0302.v2 :=
  witness% EdenMoment.prices 2418 Zone302.valid2 Bundle0302.v2
private theorem check2418 : test 2418 Bundle0302.v2 (EdenMoment.prices 2418) pk2418.result = true := by decide +kernel
theorem ok2418 : Done EdenMoment.prices 2418 := ⟨Bundle0302.v2,pk2418,check2418⟩

private noncomputable def pk2419 : Packet EdenMoment.prices 2419 Bundle0302.v3 :=
  witness% EdenMoment.prices 2419 Zone302.valid3 Bundle0302.v3
private theorem check2419 : test 2419 Bundle0302.v3 (EdenMoment.prices 2419) pk2419.result = true := by decide +kernel
theorem ok2419 : Done EdenMoment.prices 2419 := ⟨Bundle0302.v3,pk2419,check2419⟩
theorem ready : Complete prices 2416 2420 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2416) (EdenMoment.single ok2417)) (EdenMoment.merge (EdenMoment.single ok2418) (EdenMoment.single ok2419)))
end TiltSeg0604
#print axioms TiltSeg0604.ready
