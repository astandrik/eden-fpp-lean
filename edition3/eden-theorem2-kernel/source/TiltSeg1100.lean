import TiltDB
import TiltImport
import Zone0550
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1100

private noncomputable def pk4400 : Packet EdenMoment.prices 4400 Bundle0550.v0 :=
  witness% EdenMoment.prices 4400 Zone550.valid0 Bundle0550.v0
private theorem check4400 : test 4400 Bundle0550.v0 (EdenMoment.prices 4400) pk4400.result = true := by decide +kernel
theorem ok4400 : Done EdenMoment.prices 4400 := ⟨Bundle0550.v0,pk4400,check4400⟩

private noncomputable def pk4401 : Packet EdenMoment.prices 4401 Bundle0550.v1 :=
  witness% EdenMoment.prices 4401 Zone550.valid1 Bundle0550.v1
private theorem check4401 : test 4401 Bundle0550.v1 (EdenMoment.prices 4401) pk4401.result = true := by decide +kernel
theorem ok4401 : Done EdenMoment.prices 4401 := ⟨Bundle0550.v1,pk4401,check4401⟩

private noncomputable def pk4402 : Packet EdenMoment.prices 4402 Bundle0550.v2 :=
  witness% EdenMoment.prices 4402 Zone550.valid2 Bundle0550.v2
private theorem check4402 : test 4402 Bundle0550.v2 (EdenMoment.prices 4402) pk4402.result = true := by decide +kernel
theorem ok4402 : Done EdenMoment.prices 4402 := ⟨Bundle0550.v2,pk4402,check4402⟩

private noncomputable def pk4403 : Packet EdenMoment.prices 4403 Bundle0550.v3 :=
  witness% EdenMoment.prices 4403 Zone550.valid3 Bundle0550.v3
private theorem check4403 : test 4403 Bundle0550.v3 (EdenMoment.prices 4403) pk4403.result = true := by decide +kernel
theorem ok4403 : Done EdenMoment.prices 4403 := ⟨Bundle0550.v3,pk4403,check4403⟩
theorem ready : Complete prices 4400 4404 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4400) (EdenMoment.single ok4401)) (EdenMoment.merge (EdenMoment.single ok4402) (EdenMoment.single ok4403)))
end TiltSeg1100
#print axioms TiltSeg1100.ready
