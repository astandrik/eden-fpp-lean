import TiltDB
import TiltImport
import Zone0719
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1439

private noncomputable def pk5756 : Packet EdenMoment.prices 5756 Bundle0719.v4 :=
  witness% EdenMoment.prices 5756 Zone719.valid4 Bundle0719.v4
private theorem check5756 : test 5756 Bundle0719.v4 (EdenMoment.prices 5756) pk5756.result = true := by decide +kernel
theorem ok5756 : Done EdenMoment.prices 5756 := ⟨Bundle0719.v4,pk5756,check5756⟩

private noncomputable def pk5757 : Packet EdenMoment.prices 5757 Bundle0719.v5 :=
  witness% EdenMoment.prices 5757 Zone719.valid5 Bundle0719.v5
private theorem check5757 : test 5757 Bundle0719.v5 (EdenMoment.prices 5757) pk5757.result = true := by decide +kernel
theorem ok5757 : Done EdenMoment.prices 5757 := ⟨Bundle0719.v5,pk5757,check5757⟩

private noncomputable def pk5758 : Packet EdenMoment.prices 5758 Bundle0719.v6 :=
  witness% EdenMoment.prices 5758 Zone719.valid6 Bundle0719.v6
private theorem check5758 : test 5758 Bundle0719.v6 (EdenMoment.prices 5758) pk5758.result = true := by decide +kernel
theorem ok5758 : Done EdenMoment.prices 5758 := ⟨Bundle0719.v6,pk5758,check5758⟩

private noncomputable def pk5759 : Packet EdenMoment.prices 5759 Bundle0719.v7 :=
  witness% EdenMoment.prices 5759 Zone719.valid7 Bundle0719.v7
private theorem check5759 : test 5759 Bundle0719.v7 (EdenMoment.prices 5759) pk5759.result = true := by decide +kernel
theorem ok5759 : Done EdenMoment.prices 5759 := ⟨Bundle0719.v7,pk5759,check5759⟩
theorem ready : Complete prices 5756 5760 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5756) (EdenMoment.single ok5757)) (EdenMoment.merge (EdenMoment.single ok5758) (EdenMoment.single ok5759)))
end TiltSeg1439
#print axioms TiltSeg1439.ready
