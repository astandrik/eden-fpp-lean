import TiltDB
import TiltImport
import Zone0759
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1518

private noncomputable def pk6072 : Packet EdenMoment.prices 6072 Bundle0759.v0 :=
  witness% EdenMoment.prices 6072 Zone759.valid0 Bundle0759.v0
private theorem check6072 : test 6072 Bundle0759.v0 (EdenMoment.prices 6072) pk6072.result = true := by decide +kernel
theorem ok6072 : Done EdenMoment.prices 6072 := ⟨Bundle0759.v0,pk6072,check6072⟩

private noncomputable def pk6073 : Packet EdenMoment.prices 6073 Bundle0759.v1 :=
  witness% EdenMoment.prices 6073 Zone759.valid1 Bundle0759.v1
private theorem check6073 : test 6073 Bundle0759.v1 (EdenMoment.prices 6073) pk6073.result = true := by decide +kernel
theorem ok6073 : Done EdenMoment.prices 6073 := ⟨Bundle0759.v1,pk6073,check6073⟩

private noncomputable def pk6074 : Packet EdenMoment.prices 6074 Bundle0759.v2 :=
  witness% EdenMoment.prices 6074 Zone759.valid2 Bundle0759.v2
private theorem check6074 : test 6074 Bundle0759.v2 (EdenMoment.prices 6074) pk6074.result = true := by decide +kernel
theorem ok6074 : Done EdenMoment.prices 6074 := ⟨Bundle0759.v2,pk6074,check6074⟩

private noncomputable def pk6075 : Packet EdenMoment.prices 6075 Bundle0759.v3 :=
  witness% EdenMoment.prices 6075 Zone759.valid3 Bundle0759.v3
private theorem check6075 : test 6075 Bundle0759.v3 (EdenMoment.prices 6075) pk6075.result = true := by decide +kernel
theorem ok6075 : Done EdenMoment.prices 6075 := ⟨Bundle0759.v3,pk6075,check6075⟩
theorem ready : Complete prices 6072 6076 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6072) (EdenMoment.single ok6073)) (EdenMoment.merge (EdenMoment.single ok6074) (EdenMoment.single ok6075)))
end TiltSeg1518
#print axioms TiltSeg1518.ready
