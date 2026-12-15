import TiltDB
import TiltImport
import Zone0760
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1521

private noncomputable def pk6084 : Packet EdenMoment.prices 6084 Bundle0760.v4 :=
  witness% EdenMoment.prices 6084 Zone760.valid4 Bundle0760.v4
private theorem check6084 : test 6084 Bundle0760.v4 (EdenMoment.prices 6084) pk6084.result = true := by decide +kernel
theorem ok6084 : Done EdenMoment.prices 6084 := ⟨Bundle0760.v4,pk6084,check6084⟩

private noncomputable def pk6085 : Packet EdenMoment.prices 6085 Bundle0760.v5 :=
  witness% EdenMoment.prices 6085 Zone760.valid5 Bundle0760.v5
private theorem check6085 : test 6085 Bundle0760.v5 (EdenMoment.prices 6085) pk6085.result = true := by decide +kernel
theorem ok6085 : Done EdenMoment.prices 6085 := ⟨Bundle0760.v5,pk6085,check6085⟩

private noncomputable def pk6086 : Packet EdenMoment.prices 6086 Bundle0760.v6 :=
  witness% EdenMoment.prices 6086 Zone760.valid6 Bundle0760.v6
private theorem check6086 : test 6086 Bundle0760.v6 (EdenMoment.prices 6086) pk6086.result = true := by decide +kernel
theorem ok6086 : Done EdenMoment.prices 6086 := ⟨Bundle0760.v6,pk6086,check6086⟩

private noncomputable def pk6087 : Packet EdenMoment.prices 6087 Bundle0760.v7 :=
  witness% EdenMoment.prices 6087 Zone760.valid7 Bundle0760.v7
private theorem check6087 : test 6087 Bundle0760.v7 (EdenMoment.prices 6087) pk6087.result = true := by decide +kernel
theorem ok6087 : Done EdenMoment.prices 6087 := ⟨Bundle0760.v7,pk6087,check6087⟩
theorem ready : Complete prices 6084 6088 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6084) (EdenMoment.single ok6085)) (EdenMoment.merge (EdenMoment.single ok6086) (EdenMoment.single ok6087)))
end TiltSeg1521
#print axioms TiltSeg1521.ready
