import TiltDB
import TiltImport
import Zone0613
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1226

private noncomputable def pk4904 : Packet EdenMoment.prices 4904 Bundle0613.v0 :=
  witness% EdenMoment.prices 4904 Zone613.valid0 Bundle0613.v0
private theorem check4904 : test 4904 Bundle0613.v0 (EdenMoment.prices 4904) pk4904.result = true := by decide +kernel
theorem ok4904 : Done EdenMoment.prices 4904 := ⟨Bundle0613.v0,pk4904,check4904⟩

private noncomputable def pk4905 : Packet EdenMoment.prices 4905 Bundle0613.v1 :=
  witness% EdenMoment.prices 4905 Zone613.valid1 Bundle0613.v1
private theorem check4905 : test 4905 Bundle0613.v1 (EdenMoment.prices 4905) pk4905.result = true := by decide +kernel
theorem ok4905 : Done EdenMoment.prices 4905 := ⟨Bundle0613.v1,pk4905,check4905⟩

private noncomputable def pk4906 : Packet EdenMoment.prices 4906 Bundle0613.v2 :=
  witness% EdenMoment.prices 4906 Zone613.valid2 Bundle0613.v2
private theorem check4906 : test 4906 Bundle0613.v2 (EdenMoment.prices 4906) pk4906.result = true := by decide +kernel
theorem ok4906 : Done EdenMoment.prices 4906 := ⟨Bundle0613.v2,pk4906,check4906⟩

private noncomputable def pk4907 : Packet EdenMoment.prices 4907 Bundle0613.v3 :=
  witness% EdenMoment.prices 4907 Zone613.valid3 Bundle0613.v3
private theorem check4907 : test 4907 Bundle0613.v3 (EdenMoment.prices 4907) pk4907.result = true := by decide +kernel
theorem ok4907 : Done EdenMoment.prices 4907 := ⟨Bundle0613.v3,pk4907,check4907⟩
theorem ready : Complete prices 4904 4908 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4904) (EdenMoment.single ok4905)) (EdenMoment.merge (EdenMoment.single ok4906) (EdenMoment.single ok4907)))
end TiltSeg1226
#print axioms TiltSeg1226.ready
