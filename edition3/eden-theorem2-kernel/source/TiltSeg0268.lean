import TiltDB
import TiltImport
import Zone0134
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0268

private noncomputable def pk1072 : Packet EdenMoment.prices 1072 Bundle0134.v0 :=
  witness% EdenMoment.prices 1072 Zone134.valid0 Bundle0134.v0
private theorem check1072 : test 1072 Bundle0134.v0 (EdenMoment.prices 1072) pk1072.result = true := by decide +kernel
theorem ok1072 : Done EdenMoment.prices 1072 := ⟨Bundle0134.v0,pk1072,check1072⟩

private noncomputable def pk1073 : Packet EdenMoment.prices 1073 Bundle0134.v1 :=
  witness% EdenMoment.prices 1073 Zone134.valid1 Bundle0134.v1
private theorem check1073 : test 1073 Bundle0134.v1 (EdenMoment.prices 1073) pk1073.result = true := by decide +kernel
theorem ok1073 : Done EdenMoment.prices 1073 := ⟨Bundle0134.v1,pk1073,check1073⟩

private noncomputable def pk1074 : Packet EdenMoment.prices 1074 Bundle0134.v2 :=
  witness% EdenMoment.prices 1074 Zone134.valid2 Bundle0134.v2
private theorem check1074 : test 1074 Bundle0134.v2 (EdenMoment.prices 1074) pk1074.result = true := by decide +kernel
theorem ok1074 : Done EdenMoment.prices 1074 := ⟨Bundle0134.v2,pk1074,check1074⟩

private noncomputable def pk1075 : Packet EdenMoment.prices 1075 Bundle0134.v3 :=
  witness% EdenMoment.prices 1075 Zone134.valid3 Bundle0134.v3
private theorem check1075 : test 1075 Bundle0134.v3 (EdenMoment.prices 1075) pk1075.result = true := by decide +kernel
theorem ok1075 : Done EdenMoment.prices 1075 := ⟨Bundle0134.v3,pk1075,check1075⟩
theorem ready : Complete prices 1072 1076 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1072) (EdenMoment.single ok1073)) (EdenMoment.merge (EdenMoment.single ok1074) (EdenMoment.single ok1075)))
end TiltSeg0268
#print axioms TiltSeg0268.ready
