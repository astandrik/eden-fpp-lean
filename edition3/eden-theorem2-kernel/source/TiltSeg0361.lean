import TiltDB
import TiltImport
import Zone0180
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0361

private noncomputable def pk1444 : Packet EdenMoment.prices 1444 Bundle0180.v4 :=
  witness% EdenMoment.prices 1444 Zone180.valid4 Bundle0180.v4
private theorem check1444 : test 1444 Bundle0180.v4 (EdenMoment.prices 1444) pk1444.result = true := by decide +kernel
theorem ok1444 : Done EdenMoment.prices 1444 := ⟨Bundle0180.v4,pk1444,check1444⟩

private noncomputable def pk1445 : Packet EdenMoment.prices 1445 Bundle0180.v5 :=
  witness% EdenMoment.prices 1445 Zone180.valid5 Bundle0180.v5
private theorem check1445 : test 1445 Bundle0180.v5 (EdenMoment.prices 1445) pk1445.result = true := by decide +kernel
theorem ok1445 : Done EdenMoment.prices 1445 := ⟨Bundle0180.v5,pk1445,check1445⟩

private noncomputable def pk1446 : Packet EdenMoment.prices 1446 Bundle0180.v6 :=
  witness% EdenMoment.prices 1446 Zone180.valid6 Bundle0180.v6
private theorem check1446 : test 1446 Bundle0180.v6 (EdenMoment.prices 1446) pk1446.result = true := by decide +kernel
theorem ok1446 : Done EdenMoment.prices 1446 := ⟨Bundle0180.v6,pk1446,check1446⟩

private noncomputable def pk1447 : Packet EdenMoment.prices 1447 Bundle0180.v7 :=
  witness% EdenMoment.prices 1447 Zone180.valid7 Bundle0180.v7
private theorem check1447 : test 1447 Bundle0180.v7 (EdenMoment.prices 1447) pk1447.result = true := by decide +kernel
theorem ok1447 : Done EdenMoment.prices 1447 := ⟨Bundle0180.v7,pk1447,check1447⟩
theorem ready : Complete prices 1444 1448 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1444) (EdenMoment.single ok1445)) (EdenMoment.merge (EdenMoment.single ok1446) (EdenMoment.single ok1447)))
end TiltSeg0361
#print axioms TiltSeg0361.ready
