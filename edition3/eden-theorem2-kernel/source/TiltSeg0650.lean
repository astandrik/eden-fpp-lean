import TiltDB
import TiltImport
import Zone0325
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0650

private noncomputable def pk2600 : Packet EdenMoment.prices 2600 Bundle0325.v0 :=
  witness% EdenMoment.prices 2600 Zone325.valid0 Bundle0325.v0
private theorem check2600 : test 2600 Bundle0325.v0 (EdenMoment.prices 2600) pk2600.result = true := by decide +kernel
theorem ok2600 : Done EdenMoment.prices 2600 := ⟨Bundle0325.v0,pk2600,check2600⟩

private noncomputable def pk2601 : Packet EdenMoment.prices 2601 Bundle0325.v1 :=
  witness% EdenMoment.prices 2601 Zone325.valid1 Bundle0325.v1
private theorem check2601 : test 2601 Bundle0325.v1 (EdenMoment.prices 2601) pk2601.result = true := by decide +kernel
theorem ok2601 : Done EdenMoment.prices 2601 := ⟨Bundle0325.v1,pk2601,check2601⟩

private noncomputable def pk2602 : Packet EdenMoment.prices 2602 Bundle0325.v2 :=
  witness% EdenMoment.prices 2602 Zone325.valid2 Bundle0325.v2
private theorem check2602 : test 2602 Bundle0325.v2 (EdenMoment.prices 2602) pk2602.result = true := by decide +kernel
theorem ok2602 : Done EdenMoment.prices 2602 := ⟨Bundle0325.v2,pk2602,check2602⟩

private noncomputable def pk2603 : Packet EdenMoment.prices 2603 Bundle0325.v3 :=
  witness% EdenMoment.prices 2603 Zone325.valid3 Bundle0325.v3
private theorem check2603 : test 2603 Bundle0325.v3 (EdenMoment.prices 2603) pk2603.result = true := by decide +kernel
theorem ok2603 : Done EdenMoment.prices 2603 := ⟨Bundle0325.v3,pk2603,check2603⟩
theorem ready : Complete prices 2600 2604 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2600) (EdenMoment.single ok2601)) (EdenMoment.merge (EdenMoment.single ok2602) (EdenMoment.single ok2603)))
end TiltSeg0650
#print axioms TiltSeg0650.ready
