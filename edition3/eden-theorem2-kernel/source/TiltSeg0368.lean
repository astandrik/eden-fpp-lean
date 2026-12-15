import TiltDB
import TiltImport
import Zone0184
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0368

private noncomputable def pk1472 : Packet EdenMoment.prices 1472 Bundle0184.v0 :=
  witness% EdenMoment.prices 1472 Zone184.valid0 Bundle0184.v0
private theorem check1472 : test 1472 Bundle0184.v0 (EdenMoment.prices 1472) pk1472.result = true := by decide +kernel
theorem ok1472 : Done EdenMoment.prices 1472 := ⟨Bundle0184.v0,pk1472,check1472⟩

private noncomputable def pk1473 : Packet EdenMoment.prices 1473 Bundle0184.v1 :=
  witness% EdenMoment.prices 1473 Zone184.valid1 Bundle0184.v1
private theorem check1473 : test 1473 Bundle0184.v1 (EdenMoment.prices 1473) pk1473.result = true := by decide +kernel
theorem ok1473 : Done EdenMoment.prices 1473 := ⟨Bundle0184.v1,pk1473,check1473⟩

private noncomputable def pk1474 : Packet EdenMoment.prices 1474 Bundle0184.v2 :=
  witness% EdenMoment.prices 1474 Zone184.valid2 Bundle0184.v2
private theorem check1474 : test 1474 Bundle0184.v2 (EdenMoment.prices 1474) pk1474.result = true := by decide +kernel
theorem ok1474 : Done EdenMoment.prices 1474 := ⟨Bundle0184.v2,pk1474,check1474⟩

private noncomputable def pk1475 : Packet EdenMoment.prices 1475 Bundle0184.v3 :=
  witness% EdenMoment.prices 1475 Zone184.valid3 Bundle0184.v3
private theorem check1475 : test 1475 Bundle0184.v3 (EdenMoment.prices 1475) pk1475.result = true := by decide +kernel
theorem ok1475 : Done EdenMoment.prices 1475 := ⟨Bundle0184.v3,pk1475,check1475⟩
theorem ready : Complete prices 1472 1476 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1472) (EdenMoment.single ok1473)) (EdenMoment.merge (EdenMoment.single ok1474) (EdenMoment.single ok1475)))
end TiltSeg0368
#print axioms TiltSeg0368.ready
