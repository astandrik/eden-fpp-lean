import TiltDB
import TiltImport
import Zone0809
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1618

private noncomputable def pk6472 : Packet EdenMoment.prices 6472 Bundle0809.v0 :=
  witness% EdenMoment.prices 6472 Zone809.valid0 Bundle0809.v0
private theorem check6472 : test 6472 Bundle0809.v0 (EdenMoment.prices 6472) pk6472.result = true := by decide +kernel
theorem ok6472 : Done EdenMoment.prices 6472 := ⟨Bundle0809.v0,pk6472,check6472⟩

private noncomputable def pk6473 : Packet EdenMoment.prices 6473 Bundle0809.v1 :=
  witness% EdenMoment.prices 6473 Zone809.valid1 Bundle0809.v1
private theorem check6473 : test 6473 Bundle0809.v1 (EdenMoment.prices 6473) pk6473.result = true := by decide +kernel
theorem ok6473 : Done EdenMoment.prices 6473 := ⟨Bundle0809.v1,pk6473,check6473⟩

private noncomputable def pk6474 : Packet EdenMoment.prices 6474 Bundle0809.v2 :=
  witness% EdenMoment.prices 6474 Zone809.valid2 Bundle0809.v2
private theorem check6474 : test 6474 Bundle0809.v2 (EdenMoment.prices 6474) pk6474.result = true := by decide +kernel
theorem ok6474 : Done EdenMoment.prices 6474 := ⟨Bundle0809.v2,pk6474,check6474⟩

private noncomputable def pk6475 : Packet EdenMoment.prices 6475 Bundle0809.v3 :=
  witness% EdenMoment.prices 6475 Zone809.valid3 Bundle0809.v3
private theorem check6475 : test 6475 Bundle0809.v3 (EdenMoment.prices 6475) pk6475.result = true := by decide +kernel
theorem ok6475 : Done EdenMoment.prices 6475 := ⟨Bundle0809.v3,pk6475,check6475⟩
theorem ready : Complete prices 6472 6476 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6472) (EdenMoment.single ok6473)) (EdenMoment.merge (EdenMoment.single ok6474) (EdenMoment.single ok6475)))
end TiltSeg1618
#print axioms TiltSeg1618.ready
