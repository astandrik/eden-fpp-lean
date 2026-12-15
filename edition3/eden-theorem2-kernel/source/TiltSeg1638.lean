import TiltDB
import TiltImport
import Zone0819
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1638

private noncomputable def pk6552 : Packet EdenMoment.prices 6552 Bundle0819.v0 :=
  witness% EdenMoment.prices 6552 Zone819.valid0 Bundle0819.v0
private theorem check6552 : test 6552 Bundle0819.v0 (EdenMoment.prices 6552) pk6552.result = true := by decide +kernel
theorem ok6552 : Done EdenMoment.prices 6552 := ⟨Bundle0819.v0,pk6552,check6552⟩

private noncomputable def pk6553 : Packet EdenMoment.prices 6553 Bundle0819.v1 :=
  witness% EdenMoment.prices 6553 Zone819.valid1 Bundle0819.v1
private theorem check6553 : test 6553 Bundle0819.v1 (EdenMoment.prices 6553) pk6553.result = true := by decide +kernel
theorem ok6553 : Done EdenMoment.prices 6553 := ⟨Bundle0819.v1,pk6553,check6553⟩

private noncomputable def pk6554 : Packet EdenMoment.prices 6554 Bundle0819.v2 :=
  witness% EdenMoment.prices 6554 Zone819.valid2 Bundle0819.v2
private theorem check6554 : test 6554 Bundle0819.v2 (EdenMoment.prices 6554) pk6554.result = true := by decide +kernel
theorem ok6554 : Done EdenMoment.prices 6554 := ⟨Bundle0819.v2,pk6554,check6554⟩

private noncomputable def pk6555 : Packet EdenMoment.prices 6555 Bundle0819.v3 :=
  witness% EdenMoment.prices 6555 Zone819.valid3 Bundle0819.v3
private theorem check6555 : test 6555 Bundle0819.v3 (EdenMoment.prices 6555) pk6555.result = true := by decide +kernel
theorem ok6555 : Done EdenMoment.prices 6555 := ⟨Bundle0819.v3,pk6555,check6555⟩
theorem ready : Complete prices 6552 6556 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6552) (EdenMoment.single ok6553)) (EdenMoment.merge (EdenMoment.single ok6554) (EdenMoment.single ok6555)))
end TiltSeg1638
#print axioms TiltSeg1638.ready
