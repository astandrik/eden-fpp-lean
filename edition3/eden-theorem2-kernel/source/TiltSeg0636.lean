import TiltDB
import TiltImport
import Zone0318
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0636

private noncomputable def pk2544 : Packet EdenMoment.prices 2544 Bundle0318.v0 :=
  witness% EdenMoment.prices 2544 Zone318.valid0 Bundle0318.v0
private theorem check2544 : test 2544 Bundle0318.v0 (EdenMoment.prices 2544) pk2544.result = true := by decide +kernel
theorem ok2544 : Done EdenMoment.prices 2544 := ⟨Bundle0318.v0,pk2544,check2544⟩

private noncomputable def pk2545 : Packet EdenMoment.prices 2545 Bundle0318.v1 :=
  witness% EdenMoment.prices 2545 Zone318.valid1 Bundle0318.v1
private theorem check2545 : test 2545 Bundle0318.v1 (EdenMoment.prices 2545) pk2545.result = true := by decide +kernel
theorem ok2545 : Done EdenMoment.prices 2545 := ⟨Bundle0318.v1,pk2545,check2545⟩

private noncomputable def pk2546 : Packet EdenMoment.prices 2546 Bundle0318.v2 :=
  witness% EdenMoment.prices 2546 Zone318.valid2 Bundle0318.v2
private theorem check2546 : test 2546 Bundle0318.v2 (EdenMoment.prices 2546) pk2546.result = true := by decide +kernel
theorem ok2546 : Done EdenMoment.prices 2546 := ⟨Bundle0318.v2,pk2546,check2546⟩

private noncomputable def pk2547 : Packet EdenMoment.prices 2547 Bundle0318.v3 :=
  witness% EdenMoment.prices 2547 Zone318.valid3 Bundle0318.v3
private theorem check2547 : test 2547 Bundle0318.v3 (EdenMoment.prices 2547) pk2547.result = true := by decide +kernel
theorem ok2547 : Done EdenMoment.prices 2547 := ⟨Bundle0318.v3,pk2547,check2547⟩
theorem ready : Complete prices 2544 2548 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2544) (EdenMoment.single ok2545)) (EdenMoment.merge (EdenMoment.single ok2546) (EdenMoment.single ok2547)))
end TiltSeg0636
#print axioms TiltSeg0636.ready
