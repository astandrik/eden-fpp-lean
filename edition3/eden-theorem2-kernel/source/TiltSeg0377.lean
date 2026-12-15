import TiltDB
import TiltImport
import Zone0188
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0377

private noncomputable def pk1508 : Packet EdenMoment.prices 1508 Bundle0188.v4 :=
  witness% EdenMoment.prices 1508 Zone188.valid4 Bundle0188.v4
private theorem check1508 : test 1508 Bundle0188.v4 (EdenMoment.prices 1508) pk1508.result = true := by decide +kernel
theorem ok1508 : Done EdenMoment.prices 1508 := ⟨Bundle0188.v4,pk1508,check1508⟩

private noncomputable def pk1509 : Packet EdenMoment.prices 1509 Bundle0188.v5 :=
  witness% EdenMoment.prices 1509 Zone188.valid5 Bundle0188.v5
private theorem check1509 : test 1509 Bundle0188.v5 (EdenMoment.prices 1509) pk1509.result = true := by decide +kernel
theorem ok1509 : Done EdenMoment.prices 1509 := ⟨Bundle0188.v5,pk1509,check1509⟩

private noncomputable def pk1510 : Packet EdenMoment.prices 1510 Bundle0188.v6 :=
  witness% EdenMoment.prices 1510 Zone188.valid6 Bundle0188.v6
private theorem check1510 : test 1510 Bundle0188.v6 (EdenMoment.prices 1510) pk1510.result = true := by decide +kernel
theorem ok1510 : Done EdenMoment.prices 1510 := ⟨Bundle0188.v6,pk1510,check1510⟩

private noncomputable def pk1511 : Packet EdenMoment.prices 1511 Bundle0188.v7 :=
  witness% EdenMoment.prices 1511 Zone188.valid7 Bundle0188.v7
private theorem check1511 : test 1511 Bundle0188.v7 (EdenMoment.prices 1511) pk1511.result = true := by decide +kernel
theorem ok1511 : Done EdenMoment.prices 1511 := ⟨Bundle0188.v7,pk1511,check1511⟩
theorem ready : Complete prices 1508 1512 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1508) (EdenMoment.single ok1509)) (EdenMoment.merge (EdenMoment.single ok1510) (EdenMoment.single ok1511)))
end TiltSeg0377
#print axioms TiltSeg0377.ready
