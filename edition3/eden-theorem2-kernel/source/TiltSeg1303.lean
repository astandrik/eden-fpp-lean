import TiltDB
import TiltImport
import Zone0651
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1303

private noncomputable def pk5212 : Packet EdenMoment.prices 5212 Bundle0651.v4 :=
  witness% EdenMoment.prices 5212 Zone651.valid4 Bundle0651.v4
private theorem check5212 : test 5212 Bundle0651.v4 (EdenMoment.prices 5212) pk5212.result = true := by decide +kernel
theorem ok5212 : Done EdenMoment.prices 5212 := ⟨Bundle0651.v4,pk5212,check5212⟩

private noncomputable def pk5213 : Packet EdenMoment.prices 5213 Bundle0651.v5 :=
  witness% EdenMoment.prices 5213 Zone651.valid5 Bundle0651.v5
private theorem check5213 : test 5213 Bundle0651.v5 (EdenMoment.prices 5213) pk5213.result = true := by decide +kernel
theorem ok5213 : Done EdenMoment.prices 5213 := ⟨Bundle0651.v5,pk5213,check5213⟩

private noncomputable def pk5214 : Packet EdenMoment.prices 5214 Bundle0651.v6 :=
  witness% EdenMoment.prices 5214 Zone651.valid6 Bundle0651.v6
private theorem check5214 : test 5214 Bundle0651.v6 (EdenMoment.prices 5214) pk5214.result = true := by decide +kernel
theorem ok5214 : Done EdenMoment.prices 5214 := ⟨Bundle0651.v6,pk5214,check5214⟩

private noncomputable def pk5215 : Packet EdenMoment.prices 5215 Bundle0651.v7 :=
  witness% EdenMoment.prices 5215 Zone651.valid7 Bundle0651.v7
private theorem check5215 : test 5215 Bundle0651.v7 (EdenMoment.prices 5215) pk5215.result = true := by decide +kernel
theorem ok5215 : Done EdenMoment.prices 5215 := ⟨Bundle0651.v7,pk5215,check5215⟩
theorem ready : Complete prices 5212 5216 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5212) (EdenMoment.single ok5213)) (EdenMoment.merge (EdenMoment.single ok5214) (EdenMoment.single ok5215)))
end TiltSeg1303
#print axioms TiltSeg1303.ready
