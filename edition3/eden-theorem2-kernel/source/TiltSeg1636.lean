import TiltDB
import TiltImport
import Zone0818
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1636

private noncomputable def pk6544 : Packet EdenMoment.prices 6544 Bundle0818.v0 :=
  witness% EdenMoment.prices 6544 Zone818.valid0 Bundle0818.v0
private theorem check6544 : test 6544 Bundle0818.v0 (EdenMoment.prices 6544) pk6544.result = true := by decide +kernel
theorem ok6544 : Done EdenMoment.prices 6544 := ⟨Bundle0818.v0,pk6544,check6544⟩

private noncomputable def pk6545 : Packet EdenMoment.prices 6545 Bundle0818.v1 :=
  witness% EdenMoment.prices 6545 Zone818.valid1 Bundle0818.v1
private theorem check6545 : test 6545 Bundle0818.v1 (EdenMoment.prices 6545) pk6545.result = true := by decide +kernel
theorem ok6545 : Done EdenMoment.prices 6545 := ⟨Bundle0818.v1,pk6545,check6545⟩

private noncomputable def pk6546 : Packet EdenMoment.prices 6546 Bundle0818.v2 :=
  witness% EdenMoment.prices 6546 Zone818.valid2 Bundle0818.v2
private theorem check6546 : test 6546 Bundle0818.v2 (EdenMoment.prices 6546) pk6546.result = true := by decide +kernel
theorem ok6546 : Done EdenMoment.prices 6546 := ⟨Bundle0818.v2,pk6546,check6546⟩

private noncomputable def pk6547 : Packet EdenMoment.prices 6547 Bundle0818.v3 :=
  witness% EdenMoment.prices 6547 Zone818.valid3 Bundle0818.v3
private theorem check6547 : test 6547 Bundle0818.v3 (EdenMoment.prices 6547) pk6547.result = true := by decide +kernel
theorem ok6547 : Done EdenMoment.prices 6547 := ⟨Bundle0818.v3,pk6547,check6547⟩
theorem ready : Complete prices 6544 6548 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6544) (EdenMoment.single ok6545)) (EdenMoment.merge (EdenMoment.single ok6546) (EdenMoment.single ok6547)))
end TiltSeg1636
#print axioms TiltSeg1636.ready
