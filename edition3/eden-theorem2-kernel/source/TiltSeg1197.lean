import TiltDB
import TiltImport
import Zone0598
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1197

private noncomputable def pk4788 : Packet EdenMoment.prices 4788 Bundle0598.v4 :=
  witness% EdenMoment.prices 4788 Zone598.valid4 Bundle0598.v4
private theorem check4788 : test 4788 Bundle0598.v4 (EdenMoment.prices 4788) pk4788.result = true := by decide +kernel
theorem ok4788 : Done EdenMoment.prices 4788 := ⟨Bundle0598.v4,pk4788,check4788⟩

private noncomputable def pk4789 : Packet EdenMoment.prices 4789 Bundle0598.v5 :=
  witness% EdenMoment.prices 4789 Zone598.valid5 Bundle0598.v5
private theorem check4789 : test 4789 Bundle0598.v5 (EdenMoment.prices 4789) pk4789.result = true := by decide +kernel
theorem ok4789 : Done EdenMoment.prices 4789 := ⟨Bundle0598.v5,pk4789,check4789⟩

private noncomputable def pk4790 : Packet EdenMoment.prices 4790 Bundle0598.v6 :=
  witness% EdenMoment.prices 4790 Zone598.valid6 Bundle0598.v6
private theorem check4790 : test 4790 Bundle0598.v6 (EdenMoment.prices 4790) pk4790.result = true := by decide +kernel
theorem ok4790 : Done EdenMoment.prices 4790 := ⟨Bundle0598.v6,pk4790,check4790⟩

private noncomputable def pk4791 : Packet EdenMoment.prices 4791 Bundle0598.v7 :=
  witness% EdenMoment.prices 4791 Zone598.valid7 Bundle0598.v7
private theorem check4791 : test 4791 Bundle0598.v7 (EdenMoment.prices 4791) pk4791.result = true := by decide +kernel
theorem ok4791 : Done EdenMoment.prices 4791 := ⟨Bundle0598.v7,pk4791,check4791⟩
theorem ready : Complete prices 4788 4792 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4788) (EdenMoment.single ok4789)) (EdenMoment.merge (EdenMoment.single ok4790) (EdenMoment.single ok4791)))
end TiltSeg1197
#print axioms TiltSeg1197.ready
