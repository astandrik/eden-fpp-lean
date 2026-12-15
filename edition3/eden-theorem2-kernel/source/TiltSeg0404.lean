import TiltDB
import TiltImport
import Zone0202
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0404

private noncomputable def pk1616 : Packet EdenMoment.prices 1616 Bundle0202.v0 :=
  witness% EdenMoment.prices 1616 Zone202.valid0 Bundle0202.v0
private theorem check1616 : test 1616 Bundle0202.v0 (EdenMoment.prices 1616) pk1616.result = true := by decide +kernel
theorem ok1616 : Done EdenMoment.prices 1616 := ⟨Bundle0202.v0,pk1616,check1616⟩

private noncomputable def pk1617 : Packet EdenMoment.prices 1617 Bundle0202.v1 :=
  witness% EdenMoment.prices 1617 Zone202.valid1 Bundle0202.v1
private theorem check1617 : test 1617 Bundle0202.v1 (EdenMoment.prices 1617) pk1617.result = true := by decide +kernel
theorem ok1617 : Done EdenMoment.prices 1617 := ⟨Bundle0202.v1,pk1617,check1617⟩

private noncomputable def pk1618 : Packet EdenMoment.prices 1618 Bundle0202.v2 :=
  witness% EdenMoment.prices 1618 Zone202.valid2 Bundle0202.v2
private theorem check1618 : test 1618 Bundle0202.v2 (EdenMoment.prices 1618) pk1618.result = true := by decide +kernel
theorem ok1618 : Done EdenMoment.prices 1618 := ⟨Bundle0202.v2,pk1618,check1618⟩

private noncomputable def pk1619 : Packet EdenMoment.prices 1619 Bundle0202.v3 :=
  witness% EdenMoment.prices 1619 Zone202.valid3 Bundle0202.v3
private theorem check1619 : test 1619 Bundle0202.v3 (EdenMoment.prices 1619) pk1619.result = true := by decide +kernel
theorem ok1619 : Done EdenMoment.prices 1619 := ⟨Bundle0202.v3,pk1619,check1619⟩
theorem ready : Complete prices 1616 1620 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1616) (EdenMoment.single ok1617)) (EdenMoment.merge (EdenMoment.single ok1618) (EdenMoment.single ok1619)))
end TiltSeg0404
#print axioms TiltSeg0404.ready
