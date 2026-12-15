import TiltDB
import TiltImport
import Zone0077
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0154

private noncomputable def pk616 : Packet EdenMoment.prices 616 Bundle0077.v0 :=
  witness% EdenMoment.prices 616 Zone77.valid0 Bundle0077.v0
private theorem check616 : test 616 Bundle0077.v0 (EdenMoment.prices 616) pk616.result = true := by decide +kernel
theorem ok616 : Done EdenMoment.prices 616 := ⟨Bundle0077.v0,pk616,check616⟩

private noncomputable def pk617 : Packet EdenMoment.prices 617 Bundle0077.v1 :=
  witness% EdenMoment.prices 617 Zone77.valid1 Bundle0077.v1
private theorem check617 : test 617 Bundle0077.v1 (EdenMoment.prices 617) pk617.result = true := by decide +kernel
theorem ok617 : Done EdenMoment.prices 617 := ⟨Bundle0077.v1,pk617,check617⟩

private noncomputable def pk618 : Packet EdenMoment.prices 618 Bundle0077.v2 :=
  witness% EdenMoment.prices 618 Zone77.valid2 Bundle0077.v2
private theorem check618 : test 618 Bundle0077.v2 (EdenMoment.prices 618) pk618.result = true := by decide +kernel
theorem ok618 : Done EdenMoment.prices 618 := ⟨Bundle0077.v2,pk618,check618⟩

private noncomputable def pk619 : Packet EdenMoment.prices 619 Bundle0077.v3 :=
  witness% EdenMoment.prices 619 Zone77.valid3 Bundle0077.v3
private theorem check619 : test 619 Bundle0077.v3 (EdenMoment.prices 619) pk619.result = true := by decide +kernel
theorem ok619 : Done EdenMoment.prices 619 := ⟨Bundle0077.v3,pk619,check619⟩
theorem ready : Complete prices 616 620 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok616) (EdenMoment.single ok617)) (EdenMoment.merge (EdenMoment.single ok618) (EdenMoment.single ok619)))
end TiltSeg0154
#print axioms TiltSeg0154.ready
