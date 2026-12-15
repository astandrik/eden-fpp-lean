import TiltDB
import TiltImport
import Zone0577
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1154

private noncomputable def pk4616 : Packet EdenMoment.prices 4616 Bundle0577.v0 :=
  witness% EdenMoment.prices 4616 Zone577.valid0 Bundle0577.v0
private theorem check4616 : test 4616 Bundle0577.v0 (EdenMoment.prices 4616) pk4616.result = true := by decide +kernel
theorem ok4616 : Done EdenMoment.prices 4616 := ⟨Bundle0577.v0,pk4616,check4616⟩

private noncomputable def pk4617 : Packet EdenMoment.prices 4617 Bundle0577.v1 :=
  witness% EdenMoment.prices 4617 Zone577.valid1 Bundle0577.v1
private theorem check4617 : test 4617 Bundle0577.v1 (EdenMoment.prices 4617) pk4617.result = true := by decide +kernel
theorem ok4617 : Done EdenMoment.prices 4617 := ⟨Bundle0577.v1,pk4617,check4617⟩

private noncomputable def pk4618 : Packet EdenMoment.prices 4618 Bundle0577.v2 :=
  witness% EdenMoment.prices 4618 Zone577.valid2 Bundle0577.v2
private theorem check4618 : test 4618 Bundle0577.v2 (EdenMoment.prices 4618) pk4618.result = true := by decide +kernel
theorem ok4618 : Done EdenMoment.prices 4618 := ⟨Bundle0577.v2,pk4618,check4618⟩

private noncomputable def pk4619 : Packet EdenMoment.prices 4619 Bundle0577.v3 :=
  witness% EdenMoment.prices 4619 Zone577.valid3 Bundle0577.v3
private theorem check4619 : test 4619 Bundle0577.v3 (EdenMoment.prices 4619) pk4619.result = true := by decide +kernel
theorem ok4619 : Done EdenMoment.prices 4619 := ⟨Bundle0577.v3,pk4619,check4619⟩
theorem ready : Complete prices 4616 4620 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4616) (EdenMoment.single ok4617)) (EdenMoment.merge (EdenMoment.single ok4618) (EdenMoment.single ok4619)))
end TiltSeg1154
#print axioms TiltSeg1154.ready
