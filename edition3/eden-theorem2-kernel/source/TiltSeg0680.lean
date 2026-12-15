import TiltDB
import TiltImport
import Zone0340
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0680

private noncomputable def pk2720 : Packet EdenMoment.prices 2720 Bundle0340.v0 :=
  witness% EdenMoment.prices 2720 Zone340.valid0 Bundle0340.v0
private theorem check2720 : test 2720 Bundle0340.v0 (EdenMoment.prices 2720) pk2720.result = true := by decide +kernel
theorem ok2720 : Done EdenMoment.prices 2720 := ⟨Bundle0340.v0,pk2720,check2720⟩

private noncomputable def pk2721 : Packet EdenMoment.prices 2721 Bundle0340.v1 :=
  witness% EdenMoment.prices 2721 Zone340.valid1 Bundle0340.v1
private theorem check2721 : test 2721 Bundle0340.v1 (EdenMoment.prices 2721) pk2721.result = true := by decide +kernel
theorem ok2721 : Done EdenMoment.prices 2721 := ⟨Bundle0340.v1,pk2721,check2721⟩

private noncomputable def pk2722 : Packet EdenMoment.prices 2722 Bundle0340.v2 :=
  witness% EdenMoment.prices 2722 Zone340.valid2 Bundle0340.v2
private theorem check2722 : test 2722 Bundle0340.v2 (EdenMoment.prices 2722) pk2722.result = true := by decide +kernel
theorem ok2722 : Done EdenMoment.prices 2722 := ⟨Bundle0340.v2,pk2722,check2722⟩

private noncomputable def pk2723 : Packet EdenMoment.prices 2723 Bundle0340.v3 :=
  witness% EdenMoment.prices 2723 Zone340.valid3 Bundle0340.v3
private theorem check2723 : test 2723 Bundle0340.v3 (EdenMoment.prices 2723) pk2723.result = true := by decide +kernel
theorem ok2723 : Done EdenMoment.prices 2723 := ⟨Bundle0340.v3,pk2723,check2723⟩
theorem ready : Complete prices 2720 2724 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2720) (EdenMoment.single ok2721)) (EdenMoment.merge (EdenMoment.single ok2722) (EdenMoment.single ok2723)))
end TiltSeg0680
#print axioms TiltSeg0680.ready
