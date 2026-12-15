import TiltDB
import TiltImport
import Zone0509
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1018

private noncomputable def pk4072 : Packet EdenMoment.prices 4072 Bundle0509.v0 :=
  witness% EdenMoment.prices 4072 Zone509.valid0 Bundle0509.v0
private theorem check4072 : test 4072 Bundle0509.v0 (EdenMoment.prices 4072) pk4072.result = true := by decide +kernel
theorem ok4072 : Done EdenMoment.prices 4072 := ⟨Bundle0509.v0,pk4072,check4072⟩

private noncomputable def pk4073 : Packet EdenMoment.prices 4073 Bundle0509.v1 :=
  witness% EdenMoment.prices 4073 Zone509.valid1 Bundle0509.v1
private theorem check4073 : test 4073 Bundle0509.v1 (EdenMoment.prices 4073) pk4073.result = true := by decide +kernel
theorem ok4073 : Done EdenMoment.prices 4073 := ⟨Bundle0509.v1,pk4073,check4073⟩

private noncomputable def pk4074 : Packet EdenMoment.prices 4074 Bundle0509.v2 :=
  witness% EdenMoment.prices 4074 Zone509.valid2 Bundle0509.v2
private theorem check4074 : test 4074 Bundle0509.v2 (EdenMoment.prices 4074) pk4074.result = true := by decide +kernel
theorem ok4074 : Done EdenMoment.prices 4074 := ⟨Bundle0509.v2,pk4074,check4074⟩

private noncomputable def pk4075 : Packet EdenMoment.prices 4075 Bundle0509.v3 :=
  witness% EdenMoment.prices 4075 Zone509.valid3 Bundle0509.v3
private theorem check4075 : test 4075 Bundle0509.v3 (EdenMoment.prices 4075) pk4075.result = true := by decide +kernel
theorem ok4075 : Done EdenMoment.prices 4075 := ⟨Bundle0509.v3,pk4075,check4075⟩
theorem ready : Complete prices 4072 4076 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4072) (EdenMoment.single ok4073)) (EdenMoment.merge (EdenMoment.single ok4074) (EdenMoment.single ok4075)))
end TiltSeg1018
#print axioms TiltSeg1018.ready
