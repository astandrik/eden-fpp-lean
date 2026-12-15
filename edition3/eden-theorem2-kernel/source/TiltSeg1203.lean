import TiltDB
import TiltImport
import Zone0601
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1203

private noncomputable def pk4812 : Packet EdenMoment.prices 4812 Bundle0601.v4 :=
  witness% EdenMoment.prices 4812 Zone601.valid4 Bundle0601.v4
private theorem check4812 : test 4812 Bundle0601.v4 (EdenMoment.prices 4812) pk4812.result = true := by decide +kernel
theorem ok4812 : Done EdenMoment.prices 4812 := ⟨Bundle0601.v4,pk4812,check4812⟩

private noncomputable def pk4813 : Packet EdenMoment.prices 4813 Bundle0601.v5 :=
  witness% EdenMoment.prices 4813 Zone601.valid5 Bundle0601.v5
private theorem check4813 : test 4813 Bundle0601.v5 (EdenMoment.prices 4813) pk4813.result = true := by decide +kernel
theorem ok4813 : Done EdenMoment.prices 4813 := ⟨Bundle0601.v5,pk4813,check4813⟩

private noncomputable def pk4814 : Packet EdenMoment.prices 4814 Bundle0601.v6 :=
  witness% EdenMoment.prices 4814 Zone601.valid6 Bundle0601.v6
private theorem check4814 : test 4814 Bundle0601.v6 (EdenMoment.prices 4814) pk4814.result = true := by decide +kernel
theorem ok4814 : Done EdenMoment.prices 4814 := ⟨Bundle0601.v6,pk4814,check4814⟩

private noncomputable def pk4815 : Packet EdenMoment.prices 4815 Bundle0601.v7 :=
  witness% EdenMoment.prices 4815 Zone601.valid7 Bundle0601.v7
private theorem check4815 : test 4815 Bundle0601.v7 (EdenMoment.prices 4815) pk4815.result = true := by decide +kernel
theorem ok4815 : Done EdenMoment.prices 4815 := ⟨Bundle0601.v7,pk4815,check4815⟩
theorem ready : Complete prices 4812 4816 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4812) (EdenMoment.single ok4813)) (EdenMoment.merge (EdenMoment.single ok4814) (EdenMoment.single ok4815)))
end TiltSeg1203
#print axioms TiltSeg1203.ready
