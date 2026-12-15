import TiltDB
import TiltImport
import Zone0260
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0521

private noncomputable def pk2084 : Packet EdenMoment.prices 2084 Bundle0260.v4 :=
  witness% EdenMoment.prices 2084 Zone260.valid4 Bundle0260.v4
private theorem check2084 : test 2084 Bundle0260.v4 (EdenMoment.prices 2084) pk2084.result = true := by decide +kernel
theorem ok2084 : Done EdenMoment.prices 2084 := ⟨Bundle0260.v4,pk2084,check2084⟩

private noncomputable def pk2085 : Packet EdenMoment.prices 2085 Bundle0260.v5 :=
  witness% EdenMoment.prices 2085 Zone260.valid5 Bundle0260.v5
private theorem check2085 : test 2085 Bundle0260.v5 (EdenMoment.prices 2085) pk2085.result = true := by decide +kernel
theorem ok2085 : Done EdenMoment.prices 2085 := ⟨Bundle0260.v5,pk2085,check2085⟩

private noncomputable def pk2086 : Packet EdenMoment.prices 2086 Bundle0260.v6 :=
  witness% EdenMoment.prices 2086 Zone260.valid6 Bundle0260.v6
private theorem check2086 : test 2086 Bundle0260.v6 (EdenMoment.prices 2086) pk2086.result = true := by decide +kernel
theorem ok2086 : Done EdenMoment.prices 2086 := ⟨Bundle0260.v6,pk2086,check2086⟩

private noncomputable def pk2087 : Packet EdenMoment.prices 2087 Bundle0260.v7 :=
  witness% EdenMoment.prices 2087 Zone260.valid7 Bundle0260.v7
private theorem check2087 : test 2087 Bundle0260.v7 (EdenMoment.prices 2087) pk2087.result = true := by decide +kernel
theorem ok2087 : Done EdenMoment.prices 2087 := ⟨Bundle0260.v7,pk2087,check2087⟩
theorem ready : Complete prices 2084 2088 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2084) (EdenMoment.single ok2085)) (EdenMoment.merge (EdenMoment.single ok2086) (EdenMoment.single ok2087)))
end TiltSeg0521
#print axioms TiltSeg0521.ready
