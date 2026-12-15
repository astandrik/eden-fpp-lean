import TiltDB
import TiltImport
import Zone0633
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1267

private noncomputable def pk5068 : Packet EdenMoment.prices 5068 Bundle0633.v4 :=
  witness% EdenMoment.prices 5068 Zone633.valid4 Bundle0633.v4
private theorem check5068 : test 5068 Bundle0633.v4 (EdenMoment.prices 5068) pk5068.result = true := by decide +kernel
theorem ok5068 : Done EdenMoment.prices 5068 := ⟨Bundle0633.v4,pk5068,check5068⟩

private noncomputable def pk5069 : Packet EdenMoment.prices 5069 Bundle0633.v5 :=
  witness% EdenMoment.prices 5069 Zone633.valid5 Bundle0633.v5
private theorem check5069 : test 5069 Bundle0633.v5 (EdenMoment.prices 5069) pk5069.result = true := by decide +kernel
theorem ok5069 : Done EdenMoment.prices 5069 := ⟨Bundle0633.v5,pk5069,check5069⟩

private noncomputable def pk5070 : Packet EdenMoment.prices 5070 Bundle0633.v6 :=
  witness% EdenMoment.prices 5070 Zone633.valid6 Bundle0633.v6
private theorem check5070 : test 5070 Bundle0633.v6 (EdenMoment.prices 5070) pk5070.result = true := by decide +kernel
theorem ok5070 : Done EdenMoment.prices 5070 := ⟨Bundle0633.v6,pk5070,check5070⟩

private noncomputable def pk5071 : Packet EdenMoment.prices 5071 Bundle0633.v7 :=
  witness% EdenMoment.prices 5071 Zone633.valid7 Bundle0633.v7
private theorem check5071 : test 5071 Bundle0633.v7 (EdenMoment.prices 5071) pk5071.result = true := by decide +kernel
theorem ok5071 : Done EdenMoment.prices 5071 := ⟨Bundle0633.v7,pk5071,check5071⟩
theorem ready : Complete prices 5068 5072 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5068) (EdenMoment.single ok5069)) (EdenMoment.merge (EdenMoment.single ok5070) (EdenMoment.single ok5071)))
end TiltSeg1267
#print axioms TiltSeg1267.ready
