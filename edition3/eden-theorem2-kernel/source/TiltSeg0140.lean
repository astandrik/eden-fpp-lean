import TiltDB
import TiltImport
import Zone0070
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0140

private noncomputable def pk560 : Packet EdenMoment.prices 560 Bundle0070.v0 :=
  witness% EdenMoment.prices 560 Zone70.valid0 Bundle0070.v0
private theorem check560 : test 560 Bundle0070.v0 (EdenMoment.prices 560) pk560.result = true := by decide +kernel
theorem ok560 : Done EdenMoment.prices 560 := ⟨Bundle0070.v0,pk560,check560⟩

private noncomputable def pk561 : Packet EdenMoment.prices 561 Bundle0070.v1 :=
  witness% EdenMoment.prices 561 Zone70.valid1 Bundle0070.v1
private theorem check561 : test 561 Bundle0070.v1 (EdenMoment.prices 561) pk561.result = true := by decide +kernel
theorem ok561 : Done EdenMoment.prices 561 := ⟨Bundle0070.v1,pk561,check561⟩

private noncomputable def pk562 : Packet EdenMoment.prices 562 Bundle0070.v2 :=
  witness% EdenMoment.prices 562 Zone70.valid2 Bundle0070.v2
private theorem check562 : test 562 Bundle0070.v2 (EdenMoment.prices 562) pk562.result = true := by decide +kernel
theorem ok562 : Done EdenMoment.prices 562 := ⟨Bundle0070.v2,pk562,check562⟩

private noncomputable def pk563 : Packet EdenMoment.prices 563 Bundle0070.v3 :=
  witness% EdenMoment.prices 563 Zone70.valid3 Bundle0070.v3
private theorem check563 : test 563 Bundle0070.v3 (EdenMoment.prices 563) pk563.result = true := by decide +kernel
theorem ok563 : Done EdenMoment.prices 563 := ⟨Bundle0070.v3,pk563,check563⟩
theorem ready : Complete prices 560 564 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok560) (EdenMoment.single ok561)) (EdenMoment.merge (EdenMoment.single ok562) (EdenMoment.single ok563)))
end TiltSeg0140
#print axioms TiltSeg0140.ready
