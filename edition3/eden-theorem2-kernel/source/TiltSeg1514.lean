import TiltDB
import TiltImport
import Zone0757
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1514

private noncomputable def pk6056 : Packet EdenMoment.prices 6056 Bundle0757.v0 :=
  witness% EdenMoment.prices 6056 Zone757.valid0 Bundle0757.v0
private theorem check6056 : test 6056 Bundle0757.v0 (EdenMoment.prices 6056) pk6056.result = true := by decide +kernel
theorem ok6056 : Done EdenMoment.prices 6056 := ⟨Bundle0757.v0,pk6056,check6056⟩

private noncomputable def pk6057 : Packet EdenMoment.prices 6057 Bundle0757.v1 :=
  witness% EdenMoment.prices 6057 Zone757.valid1 Bundle0757.v1
private theorem check6057 : test 6057 Bundle0757.v1 (EdenMoment.prices 6057) pk6057.result = true := by decide +kernel
theorem ok6057 : Done EdenMoment.prices 6057 := ⟨Bundle0757.v1,pk6057,check6057⟩

private noncomputable def pk6058 : Packet EdenMoment.prices 6058 Bundle0757.v2 :=
  witness% EdenMoment.prices 6058 Zone757.valid2 Bundle0757.v2
private theorem check6058 : test 6058 Bundle0757.v2 (EdenMoment.prices 6058) pk6058.result = true := by decide +kernel
theorem ok6058 : Done EdenMoment.prices 6058 := ⟨Bundle0757.v2,pk6058,check6058⟩

private noncomputable def pk6059 : Packet EdenMoment.prices 6059 Bundle0757.v3 :=
  witness% EdenMoment.prices 6059 Zone757.valid3 Bundle0757.v3
private theorem check6059 : test 6059 Bundle0757.v3 (EdenMoment.prices 6059) pk6059.result = true := by decide +kernel
theorem ok6059 : Done EdenMoment.prices 6059 := ⟨Bundle0757.v3,pk6059,check6059⟩
theorem ready : Complete prices 6056 6060 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6056) (EdenMoment.single ok6057)) (EdenMoment.merge (EdenMoment.single ok6058) (EdenMoment.single ok6059)))
end TiltSeg1514
#print axioms TiltSeg1514.ready
