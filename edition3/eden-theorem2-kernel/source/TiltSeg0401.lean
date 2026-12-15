import TiltDB
import TiltImport
import Zone0200
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0401

private noncomputable def pk1604 : Packet EdenMoment.prices 1604 Bundle0200.v4 :=
  witness% EdenMoment.prices 1604 Zone200.valid4 Bundle0200.v4
private theorem check1604 : test 1604 Bundle0200.v4 (EdenMoment.prices 1604) pk1604.result = true := by decide +kernel
theorem ok1604 : Done EdenMoment.prices 1604 := ⟨Bundle0200.v4,pk1604,check1604⟩

private noncomputable def pk1605 : Packet EdenMoment.prices 1605 Bundle0200.v5 :=
  witness% EdenMoment.prices 1605 Zone200.valid5 Bundle0200.v5
private theorem check1605 : test 1605 Bundle0200.v5 (EdenMoment.prices 1605) pk1605.result = true := by decide +kernel
theorem ok1605 : Done EdenMoment.prices 1605 := ⟨Bundle0200.v5,pk1605,check1605⟩

private noncomputable def pk1606 : Packet EdenMoment.prices 1606 Bundle0200.v6 :=
  witness% EdenMoment.prices 1606 Zone200.valid6 Bundle0200.v6
private theorem check1606 : test 1606 Bundle0200.v6 (EdenMoment.prices 1606) pk1606.result = true := by decide +kernel
theorem ok1606 : Done EdenMoment.prices 1606 := ⟨Bundle0200.v6,pk1606,check1606⟩

private noncomputable def pk1607 : Packet EdenMoment.prices 1607 Bundle0200.v7 :=
  witness% EdenMoment.prices 1607 Zone200.valid7 Bundle0200.v7
private theorem check1607 : test 1607 Bundle0200.v7 (EdenMoment.prices 1607) pk1607.result = true := by decide +kernel
theorem ok1607 : Done EdenMoment.prices 1607 := ⟨Bundle0200.v7,pk1607,check1607⟩
theorem ready : Complete prices 1604 1608 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1604) (EdenMoment.single ok1605)) (EdenMoment.merge (EdenMoment.single ok1606) (EdenMoment.single ok1607)))
end TiltSeg0401
#print axioms TiltSeg0401.ready
