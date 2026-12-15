import TiltDB
import TiltImport
import Zone0765
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1530

private noncomputable def pk6120 : Packet EdenMoment.prices 6120 Bundle0765.v0 :=
  witness% EdenMoment.prices 6120 Zone765.valid0 Bundle0765.v0
private theorem check6120 : test 6120 Bundle0765.v0 (EdenMoment.prices 6120) pk6120.result = true := by decide +kernel
theorem ok6120 : Done EdenMoment.prices 6120 := ⟨Bundle0765.v0,pk6120,check6120⟩

private noncomputable def pk6121 : Packet EdenMoment.prices 6121 Bundle0765.v1 :=
  witness% EdenMoment.prices 6121 Zone765.valid1 Bundle0765.v1
private theorem check6121 : test 6121 Bundle0765.v1 (EdenMoment.prices 6121) pk6121.result = true := by decide +kernel
theorem ok6121 : Done EdenMoment.prices 6121 := ⟨Bundle0765.v1,pk6121,check6121⟩

private noncomputable def pk6122 : Packet EdenMoment.prices 6122 Bundle0765.v2 :=
  witness% EdenMoment.prices 6122 Zone765.valid2 Bundle0765.v2
private theorem check6122 : test 6122 Bundle0765.v2 (EdenMoment.prices 6122) pk6122.result = true := by decide +kernel
theorem ok6122 : Done EdenMoment.prices 6122 := ⟨Bundle0765.v2,pk6122,check6122⟩

private noncomputable def pk6123 : Packet EdenMoment.prices 6123 Bundle0765.v3 :=
  witness% EdenMoment.prices 6123 Zone765.valid3 Bundle0765.v3
private theorem check6123 : test 6123 Bundle0765.v3 (EdenMoment.prices 6123) pk6123.result = true := by decide +kernel
theorem ok6123 : Done EdenMoment.prices 6123 := ⟨Bundle0765.v3,pk6123,check6123⟩
theorem ready : Complete prices 6120 6124 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6120) (EdenMoment.single ok6121)) (EdenMoment.merge (EdenMoment.single ok6122) (EdenMoment.single ok6123)))
end TiltSeg1530
#print axioms TiltSeg1530.ready
