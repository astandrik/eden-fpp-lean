import TiltDB
import TiltImport
import Zone0563
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1127

private noncomputable def pk4508 : Packet EdenMoment.prices 4508 Bundle0563.v4 :=
  witness% EdenMoment.prices 4508 Zone563.valid4 Bundle0563.v4
private theorem check4508 : test 4508 Bundle0563.v4 (EdenMoment.prices 4508) pk4508.result = true := by decide +kernel
theorem ok4508 : Done EdenMoment.prices 4508 := ⟨Bundle0563.v4,pk4508,check4508⟩

private noncomputable def pk4509 : Packet EdenMoment.prices 4509 Bundle0563.v5 :=
  witness% EdenMoment.prices 4509 Zone563.valid5 Bundle0563.v5
private theorem check4509 : test 4509 Bundle0563.v5 (EdenMoment.prices 4509) pk4509.result = true := by decide +kernel
theorem ok4509 : Done EdenMoment.prices 4509 := ⟨Bundle0563.v5,pk4509,check4509⟩

private noncomputable def pk4510 : Packet EdenMoment.prices 4510 Bundle0563.v6 :=
  witness% EdenMoment.prices 4510 Zone563.valid6 Bundle0563.v6
private theorem check4510 : test 4510 Bundle0563.v6 (EdenMoment.prices 4510) pk4510.result = true := by decide +kernel
theorem ok4510 : Done EdenMoment.prices 4510 := ⟨Bundle0563.v6,pk4510,check4510⟩

private noncomputable def pk4511 : Packet EdenMoment.prices 4511 Bundle0563.v7 :=
  witness% EdenMoment.prices 4511 Zone563.valid7 Bundle0563.v7
private theorem check4511 : test 4511 Bundle0563.v7 (EdenMoment.prices 4511) pk4511.result = true := by decide +kernel
theorem ok4511 : Done EdenMoment.prices 4511 := ⟨Bundle0563.v7,pk4511,check4511⟩
theorem ready : Complete prices 4508 4512 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4508) (EdenMoment.single ok4509)) (EdenMoment.merge (EdenMoment.single ok4510) (EdenMoment.single ok4511)))
end TiltSeg1127
#print axioms TiltSeg1127.ready
