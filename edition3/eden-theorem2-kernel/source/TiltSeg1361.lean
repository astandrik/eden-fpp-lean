import TiltDB
import TiltImport
import Zone0680
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1361

private noncomputable def pk5444 : Packet EdenMoment.prices 5444 Bundle0680.v4 :=
  witness% EdenMoment.prices 5444 Zone680.valid4 Bundle0680.v4
private theorem check5444 : test 5444 Bundle0680.v4 (EdenMoment.prices 5444) pk5444.result = true := by decide +kernel
theorem ok5444 : Done EdenMoment.prices 5444 := ⟨Bundle0680.v4,pk5444,check5444⟩

private noncomputable def pk5445 : Packet EdenMoment.prices 5445 Bundle0680.v5 :=
  witness% EdenMoment.prices 5445 Zone680.valid5 Bundle0680.v5
private theorem check5445 : test 5445 Bundle0680.v5 (EdenMoment.prices 5445) pk5445.result = true := by decide +kernel
theorem ok5445 : Done EdenMoment.prices 5445 := ⟨Bundle0680.v5,pk5445,check5445⟩

private noncomputable def pk5446 : Packet EdenMoment.prices 5446 Bundle0680.v6 :=
  witness% EdenMoment.prices 5446 Zone680.valid6 Bundle0680.v6
private theorem check5446 : test 5446 Bundle0680.v6 (EdenMoment.prices 5446) pk5446.result = true := by decide +kernel
theorem ok5446 : Done EdenMoment.prices 5446 := ⟨Bundle0680.v6,pk5446,check5446⟩

private noncomputable def pk5447 : Packet EdenMoment.prices 5447 Bundle0680.v7 :=
  witness% EdenMoment.prices 5447 Zone680.valid7 Bundle0680.v7
private theorem check5447 : test 5447 Bundle0680.v7 (EdenMoment.prices 5447) pk5447.result = true := by decide +kernel
theorem ok5447 : Done EdenMoment.prices 5447 := ⟨Bundle0680.v7,pk5447,check5447⟩
theorem ready : Complete prices 5444 5448 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5444) (EdenMoment.single ok5445)) (EdenMoment.merge (EdenMoment.single ok5446) (EdenMoment.single ok5447)))
end TiltSeg1361
#print axioms TiltSeg1361.ready
