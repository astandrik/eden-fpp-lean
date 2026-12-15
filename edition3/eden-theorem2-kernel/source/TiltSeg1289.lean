import TiltDB
import TiltImport
import Zone0644
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1289

private noncomputable def pk5156 : Packet EdenMoment.prices 5156 Bundle0644.v4 :=
  witness% EdenMoment.prices 5156 Zone644.valid4 Bundle0644.v4
private theorem check5156 : test 5156 Bundle0644.v4 (EdenMoment.prices 5156) pk5156.result = true := by decide +kernel
theorem ok5156 : Done EdenMoment.prices 5156 := ⟨Bundle0644.v4,pk5156,check5156⟩

private noncomputable def pk5157 : Packet EdenMoment.prices 5157 Bundle0644.v5 :=
  witness% EdenMoment.prices 5157 Zone644.valid5 Bundle0644.v5
private theorem check5157 : test 5157 Bundle0644.v5 (EdenMoment.prices 5157) pk5157.result = true := by decide +kernel
theorem ok5157 : Done EdenMoment.prices 5157 := ⟨Bundle0644.v5,pk5157,check5157⟩

private noncomputable def pk5158 : Packet EdenMoment.prices 5158 Bundle0644.v6 :=
  witness% EdenMoment.prices 5158 Zone644.valid6 Bundle0644.v6
private theorem check5158 : test 5158 Bundle0644.v6 (EdenMoment.prices 5158) pk5158.result = true := by decide +kernel
theorem ok5158 : Done EdenMoment.prices 5158 := ⟨Bundle0644.v6,pk5158,check5158⟩

private noncomputable def pk5159 : Packet EdenMoment.prices 5159 Bundle0644.v7 :=
  witness% EdenMoment.prices 5159 Zone644.valid7 Bundle0644.v7
private theorem check5159 : test 5159 Bundle0644.v7 (EdenMoment.prices 5159) pk5159.result = true := by decide +kernel
theorem ok5159 : Done EdenMoment.prices 5159 := ⟨Bundle0644.v7,pk5159,check5159⟩
theorem ready : Complete prices 5156 5160 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5156) (EdenMoment.single ok5157)) (EdenMoment.merge (EdenMoment.single ok5158) (EdenMoment.single ok5159)))
end TiltSeg1289
#print axioms TiltSeg1289.ready
