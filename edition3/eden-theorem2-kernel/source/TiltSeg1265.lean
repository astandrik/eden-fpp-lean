import TiltDB
import TiltImport
import Zone0632
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1265

private noncomputable def pk5060 : Packet EdenMoment.prices 5060 Bundle0632.v4 :=
  witness% EdenMoment.prices 5060 Zone632.valid4 Bundle0632.v4
private theorem check5060 : test 5060 Bundle0632.v4 (EdenMoment.prices 5060) pk5060.result = true := by decide +kernel
theorem ok5060 : Done EdenMoment.prices 5060 := ⟨Bundle0632.v4,pk5060,check5060⟩

private noncomputable def pk5061 : Packet EdenMoment.prices 5061 Bundle0632.v5 :=
  witness% EdenMoment.prices 5061 Zone632.valid5 Bundle0632.v5
private theorem check5061 : test 5061 Bundle0632.v5 (EdenMoment.prices 5061) pk5061.result = true := by decide +kernel
theorem ok5061 : Done EdenMoment.prices 5061 := ⟨Bundle0632.v5,pk5061,check5061⟩

private noncomputable def pk5062 : Packet EdenMoment.prices 5062 Bundle0632.v6 :=
  witness% EdenMoment.prices 5062 Zone632.valid6 Bundle0632.v6
private theorem check5062 : test 5062 Bundle0632.v6 (EdenMoment.prices 5062) pk5062.result = true := by decide +kernel
theorem ok5062 : Done EdenMoment.prices 5062 := ⟨Bundle0632.v6,pk5062,check5062⟩

private noncomputable def pk5063 : Packet EdenMoment.prices 5063 Bundle0632.v7 :=
  witness% EdenMoment.prices 5063 Zone632.valid7 Bundle0632.v7
private theorem check5063 : test 5063 Bundle0632.v7 (EdenMoment.prices 5063) pk5063.result = true := by decide +kernel
theorem ok5063 : Done EdenMoment.prices 5063 := ⟨Bundle0632.v7,pk5063,check5063⟩
theorem ready : Complete prices 5060 5064 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5060) (EdenMoment.single ok5061)) (EdenMoment.merge (EdenMoment.single ok5062) (EdenMoment.single ok5063)))
end TiltSeg1265
#print axioms TiltSeg1265.ready
