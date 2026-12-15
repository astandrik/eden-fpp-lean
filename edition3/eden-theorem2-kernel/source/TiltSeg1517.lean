import TiltDB
import TiltImport
import Zone0758
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1517

private noncomputable def pk6068 : Packet EdenMoment.prices 6068 Bundle0758.v4 :=
  witness% EdenMoment.prices 6068 Zone758.valid4 Bundle0758.v4
private theorem check6068 : test 6068 Bundle0758.v4 (EdenMoment.prices 6068) pk6068.result = true := by decide +kernel
theorem ok6068 : Done EdenMoment.prices 6068 := ⟨Bundle0758.v4,pk6068,check6068⟩

private noncomputable def pk6069 : Packet EdenMoment.prices 6069 Bundle0758.v5 :=
  witness% EdenMoment.prices 6069 Zone758.valid5 Bundle0758.v5
private theorem check6069 : test 6069 Bundle0758.v5 (EdenMoment.prices 6069) pk6069.result = true := by decide +kernel
theorem ok6069 : Done EdenMoment.prices 6069 := ⟨Bundle0758.v5,pk6069,check6069⟩

private noncomputable def pk6070 : Packet EdenMoment.prices 6070 Bundle0758.v6 :=
  witness% EdenMoment.prices 6070 Zone758.valid6 Bundle0758.v6
private theorem check6070 : test 6070 Bundle0758.v6 (EdenMoment.prices 6070) pk6070.result = true := by decide +kernel
theorem ok6070 : Done EdenMoment.prices 6070 := ⟨Bundle0758.v6,pk6070,check6070⟩

private noncomputable def pk6071 : Packet EdenMoment.prices 6071 Bundle0758.v7 :=
  witness% EdenMoment.prices 6071 Zone758.valid7 Bundle0758.v7
private theorem check6071 : test 6071 Bundle0758.v7 (EdenMoment.prices 6071) pk6071.result = true := by decide +kernel
theorem ok6071 : Done EdenMoment.prices 6071 := ⟨Bundle0758.v7,pk6071,check6071⟩
theorem ready : Complete prices 6068 6072 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6068) (EdenMoment.single ok6069)) (EdenMoment.merge (EdenMoment.single ok6070) (EdenMoment.single ok6071)))
end TiltSeg1517
#print axioms TiltSeg1517.ready
