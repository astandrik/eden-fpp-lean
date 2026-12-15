import TiltDB
import TiltImport
import Zone0258
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0517

private noncomputable def pk2068 : Packet EdenMoment.prices 2068 Bundle0258.v4 :=
  witness% EdenMoment.prices 2068 Zone258.valid4 Bundle0258.v4
private theorem check2068 : test 2068 Bundle0258.v4 (EdenMoment.prices 2068) pk2068.result = true := by decide +kernel
theorem ok2068 : Done EdenMoment.prices 2068 := ⟨Bundle0258.v4,pk2068,check2068⟩

private noncomputable def pk2069 : Packet EdenMoment.prices 2069 Bundle0258.v5 :=
  witness% EdenMoment.prices 2069 Zone258.valid5 Bundle0258.v5
private theorem check2069 : test 2069 Bundle0258.v5 (EdenMoment.prices 2069) pk2069.result = true := by decide +kernel
theorem ok2069 : Done EdenMoment.prices 2069 := ⟨Bundle0258.v5,pk2069,check2069⟩

private noncomputable def pk2070 : Packet EdenMoment.prices 2070 Bundle0258.v6 :=
  witness% EdenMoment.prices 2070 Zone258.valid6 Bundle0258.v6
private theorem check2070 : test 2070 Bundle0258.v6 (EdenMoment.prices 2070) pk2070.result = true := by decide +kernel
theorem ok2070 : Done EdenMoment.prices 2070 := ⟨Bundle0258.v6,pk2070,check2070⟩

private noncomputable def pk2071 : Packet EdenMoment.prices 2071 Bundle0258.v7 :=
  witness% EdenMoment.prices 2071 Zone258.valid7 Bundle0258.v7
private theorem check2071 : test 2071 Bundle0258.v7 (EdenMoment.prices 2071) pk2071.result = true := by decide +kernel
theorem ok2071 : Done EdenMoment.prices 2071 := ⟨Bundle0258.v7,pk2071,check2071⟩
theorem ready : Complete prices 2068 2072 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2068) (EdenMoment.single ok2069)) (EdenMoment.merge (EdenMoment.single ok2070) (EdenMoment.single ok2071)))
end TiltSeg0517
#print axioms TiltSeg0517.ready
