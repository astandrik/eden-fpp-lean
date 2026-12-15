import TiltDB
import TiltImport
import Zone0541
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1082

private noncomputable def pk4328 : Packet EdenMoment.prices 4328 Bundle0541.v0 :=
  witness% EdenMoment.prices 4328 Zone541.valid0 Bundle0541.v0
private theorem check4328 : test 4328 Bundle0541.v0 (EdenMoment.prices 4328) pk4328.result = true := by decide +kernel
theorem ok4328 : Done EdenMoment.prices 4328 := ⟨Bundle0541.v0,pk4328,check4328⟩

private noncomputable def pk4329 : Packet EdenMoment.prices 4329 Bundle0541.v1 :=
  witness% EdenMoment.prices 4329 Zone541.valid1 Bundle0541.v1
private theorem check4329 : test 4329 Bundle0541.v1 (EdenMoment.prices 4329) pk4329.result = true := by decide +kernel
theorem ok4329 : Done EdenMoment.prices 4329 := ⟨Bundle0541.v1,pk4329,check4329⟩

private noncomputable def pk4330 : Packet EdenMoment.prices 4330 Bundle0541.v2 :=
  witness% EdenMoment.prices 4330 Zone541.valid2 Bundle0541.v2
private theorem check4330 : test 4330 Bundle0541.v2 (EdenMoment.prices 4330) pk4330.result = true := by decide +kernel
theorem ok4330 : Done EdenMoment.prices 4330 := ⟨Bundle0541.v2,pk4330,check4330⟩

private noncomputable def pk4331 : Packet EdenMoment.prices 4331 Bundle0541.v3 :=
  witness% EdenMoment.prices 4331 Zone541.valid3 Bundle0541.v3
private theorem check4331 : test 4331 Bundle0541.v3 (EdenMoment.prices 4331) pk4331.result = true := by decide +kernel
theorem ok4331 : Done EdenMoment.prices 4331 := ⟨Bundle0541.v3,pk4331,check4331⟩
theorem ready : Complete prices 4328 4332 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4328) (EdenMoment.single ok4329)) (EdenMoment.merge (EdenMoment.single ok4330) (EdenMoment.single ok4331)))
end TiltSeg1082
#print axioms TiltSeg1082.ready
