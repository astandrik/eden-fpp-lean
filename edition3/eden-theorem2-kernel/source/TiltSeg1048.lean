import TiltDB
import TiltImport
import Zone0524
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1048

private noncomputable def pk4192 : Packet EdenMoment.prices 4192 Bundle0524.v0 :=
  witness% EdenMoment.prices 4192 Zone524.valid0 Bundle0524.v0
private theorem check4192 : test 4192 Bundle0524.v0 (EdenMoment.prices 4192) pk4192.result = true := by decide +kernel
theorem ok4192 : Done EdenMoment.prices 4192 := ⟨Bundle0524.v0,pk4192,check4192⟩

private noncomputable def pk4193 : Packet EdenMoment.prices 4193 Bundle0524.v1 :=
  witness% EdenMoment.prices 4193 Zone524.valid1 Bundle0524.v1
private theorem check4193 : test 4193 Bundle0524.v1 (EdenMoment.prices 4193) pk4193.result = true := by decide +kernel
theorem ok4193 : Done EdenMoment.prices 4193 := ⟨Bundle0524.v1,pk4193,check4193⟩

private noncomputable def pk4194 : Packet EdenMoment.prices 4194 Bundle0524.v2 :=
  witness% EdenMoment.prices 4194 Zone524.valid2 Bundle0524.v2
private theorem check4194 : test 4194 Bundle0524.v2 (EdenMoment.prices 4194) pk4194.result = true := by decide +kernel
theorem ok4194 : Done EdenMoment.prices 4194 := ⟨Bundle0524.v2,pk4194,check4194⟩

private noncomputable def pk4195 : Packet EdenMoment.prices 4195 Bundle0524.v3 :=
  witness% EdenMoment.prices 4195 Zone524.valid3 Bundle0524.v3
private theorem check4195 : test 4195 Bundle0524.v3 (EdenMoment.prices 4195) pk4195.result = true := by decide +kernel
theorem ok4195 : Done EdenMoment.prices 4195 := ⟨Bundle0524.v3,pk4195,check4195⟩
theorem ready : Complete prices 4192 4196 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4192) (EdenMoment.single ok4193)) (EdenMoment.merge (EdenMoment.single ok4194) (EdenMoment.single ok4195)))
end TiltSeg1048
#print axioms TiltSeg1048.ready
