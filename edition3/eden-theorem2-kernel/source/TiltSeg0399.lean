import TiltDB
import TiltImport
import Zone0199
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0399

private noncomputable def pk1596 : Packet EdenMoment.prices 1596 Bundle0199.v4 :=
  witness% EdenMoment.prices 1596 Zone199.valid4 Bundle0199.v4
private theorem check1596 : test 1596 Bundle0199.v4 (EdenMoment.prices 1596) pk1596.result = true := by decide +kernel
theorem ok1596 : Done EdenMoment.prices 1596 := ⟨Bundle0199.v4,pk1596,check1596⟩

private noncomputable def pk1597 : Packet EdenMoment.prices 1597 Bundle0199.v5 :=
  witness% EdenMoment.prices 1597 Zone199.valid5 Bundle0199.v5
private theorem check1597 : test 1597 Bundle0199.v5 (EdenMoment.prices 1597) pk1597.result = true := by decide +kernel
theorem ok1597 : Done EdenMoment.prices 1597 := ⟨Bundle0199.v5,pk1597,check1597⟩

private noncomputable def pk1598 : Packet EdenMoment.prices 1598 Bundle0199.v6 :=
  witness% EdenMoment.prices 1598 Zone199.valid6 Bundle0199.v6
private theorem check1598 : test 1598 Bundle0199.v6 (EdenMoment.prices 1598) pk1598.result = true := by decide +kernel
theorem ok1598 : Done EdenMoment.prices 1598 := ⟨Bundle0199.v6,pk1598,check1598⟩

private noncomputable def pk1599 : Packet EdenMoment.prices 1599 Bundle0199.v7 :=
  witness% EdenMoment.prices 1599 Zone199.valid7 Bundle0199.v7
private theorem check1599 : test 1599 Bundle0199.v7 (EdenMoment.prices 1599) pk1599.result = true := by decide +kernel
theorem ok1599 : Done EdenMoment.prices 1599 := ⟨Bundle0199.v7,pk1599,check1599⟩
theorem ready : Complete prices 1596 1600 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1596) (EdenMoment.single ok1597)) (EdenMoment.merge (EdenMoment.single ok1598) (EdenMoment.single ok1599)))
end TiltSeg0399
#print axioms TiltSeg0399.ready
