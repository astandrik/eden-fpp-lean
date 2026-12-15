import TiltDB
import TiltImport
import Zone0327
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0654

private noncomputable def pk2616 : Packet EdenMoment.prices 2616 Bundle0327.v0 :=
  witness% EdenMoment.prices 2616 Zone327.valid0 Bundle0327.v0
private theorem check2616 : test 2616 Bundle0327.v0 (EdenMoment.prices 2616) pk2616.result = true := by decide +kernel
theorem ok2616 : Done EdenMoment.prices 2616 := ⟨Bundle0327.v0,pk2616,check2616⟩

private noncomputable def pk2617 : Packet EdenMoment.prices 2617 Bundle0327.v1 :=
  witness% EdenMoment.prices 2617 Zone327.valid1 Bundle0327.v1
private theorem check2617 : test 2617 Bundle0327.v1 (EdenMoment.prices 2617) pk2617.result = true := by decide +kernel
theorem ok2617 : Done EdenMoment.prices 2617 := ⟨Bundle0327.v1,pk2617,check2617⟩

private noncomputable def pk2618 : Packet EdenMoment.prices 2618 Bundle0327.v2 :=
  witness% EdenMoment.prices 2618 Zone327.valid2 Bundle0327.v2
private theorem check2618 : test 2618 Bundle0327.v2 (EdenMoment.prices 2618) pk2618.result = true := by decide +kernel
theorem ok2618 : Done EdenMoment.prices 2618 := ⟨Bundle0327.v2,pk2618,check2618⟩

private noncomputable def pk2619 : Packet EdenMoment.prices 2619 Bundle0327.v3 :=
  witness% EdenMoment.prices 2619 Zone327.valid3 Bundle0327.v3
private theorem check2619 : test 2619 Bundle0327.v3 (EdenMoment.prices 2619) pk2619.result = true := by decide +kernel
theorem ok2619 : Done EdenMoment.prices 2619 := ⟨Bundle0327.v3,pk2619,check2619⟩
theorem ready : Complete prices 2616 2620 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2616) (EdenMoment.single ok2617)) (EdenMoment.merge (EdenMoment.single ok2618) (EdenMoment.single ok2619)))
end TiltSeg0654
#print axioms TiltSeg0654.ready
