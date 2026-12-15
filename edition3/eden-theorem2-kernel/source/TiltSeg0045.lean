import TiltDB
import TiltImport
import Zone0022
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0045

private noncomputable def pk180 : Packet EdenMoment.prices 180 Bundle0022.v4 :=
  witness% EdenMoment.prices 180 Zone22.valid4 Bundle0022.v4
private theorem check180 : test 180 Bundle0022.v4 (EdenMoment.prices 180) pk180.result = true := by decide +kernel
theorem ok180 : Done EdenMoment.prices 180 := ⟨Bundle0022.v4,pk180,check180⟩

private noncomputable def pk181 : Packet EdenMoment.prices 181 Bundle0022.v5 :=
  witness% EdenMoment.prices 181 Zone22.valid5 Bundle0022.v5
private theorem check181 : test 181 Bundle0022.v5 (EdenMoment.prices 181) pk181.result = true := by decide +kernel
theorem ok181 : Done EdenMoment.prices 181 := ⟨Bundle0022.v5,pk181,check181⟩

private noncomputable def pk182 : Packet EdenMoment.prices 182 Bundle0022.v6 :=
  witness% EdenMoment.prices 182 Zone22.valid6 Bundle0022.v6
private theorem check182 : test 182 Bundle0022.v6 (EdenMoment.prices 182) pk182.result = true := by decide +kernel
theorem ok182 : Done EdenMoment.prices 182 := ⟨Bundle0022.v6,pk182,check182⟩

private noncomputable def pk183 : Packet EdenMoment.prices 183 Bundle0022.v7 :=
  witness% EdenMoment.prices 183 Zone22.valid7 Bundle0022.v7
private theorem check183 : test 183 Bundle0022.v7 (EdenMoment.prices 183) pk183.result = true := by decide +kernel
theorem ok183 : Done EdenMoment.prices 183 := ⟨Bundle0022.v7,pk183,check183⟩
theorem ready : Complete prices 180 184 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok180) (EdenMoment.single ok181)) (EdenMoment.merge (EdenMoment.single ok182) (EdenMoment.single ok183)))
end TiltSeg0045
#print axioms TiltSeg0045.ready
