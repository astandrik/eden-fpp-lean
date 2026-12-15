import TiltDB
import TiltImport
import Zone0747
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1495

private noncomputable def pk5980 : Packet EdenMoment.prices 5980 Bundle0747.v4 :=
  witness% EdenMoment.prices 5980 Zone747.valid4 Bundle0747.v4
private theorem check5980 : test 5980 Bundle0747.v4 (EdenMoment.prices 5980) pk5980.result = true := by decide +kernel
theorem ok5980 : Done EdenMoment.prices 5980 := ⟨Bundle0747.v4,pk5980,check5980⟩

private noncomputable def pk5981 : Packet EdenMoment.prices 5981 Bundle0747.v5 :=
  witness% EdenMoment.prices 5981 Zone747.valid5 Bundle0747.v5
private theorem check5981 : test 5981 Bundle0747.v5 (EdenMoment.prices 5981) pk5981.result = true := by decide +kernel
theorem ok5981 : Done EdenMoment.prices 5981 := ⟨Bundle0747.v5,pk5981,check5981⟩

private noncomputable def pk5982 : Packet EdenMoment.prices 5982 Bundle0747.v6 :=
  witness% EdenMoment.prices 5982 Zone747.valid6 Bundle0747.v6
private theorem check5982 : test 5982 Bundle0747.v6 (EdenMoment.prices 5982) pk5982.result = true := by decide +kernel
theorem ok5982 : Done EdenMoment.prices 5982 := ⟨Bundle0747.v6,pk5982,check5982⟩

private noncomputable def pk5983 : Packet EdenMoment.prices 5983 Bundle0747.v7 :=
  witness% EdenMoment.prices 5983 Zone747.valid7 Bundle0747.v7
private theorem check5983 : test 5983 Bundle0747.v7 (EdenMoment.prices 5983) pk5983.result = true := by decide +kernel
theorem ok5983 : Done EdenMoment.prices 5983 := ⟨Bundle0747.v7,pk5983,check5983⟩
theorem ready : Complete prices 5980 5984 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5980) (EdenMoment.single ok5981)) (EdenMoment.merge (EdenMoment.single ok5982) (EdenMoment.single ok5983)))
end TiltSeg1495
#print axioms TiltSeg1495.ready
