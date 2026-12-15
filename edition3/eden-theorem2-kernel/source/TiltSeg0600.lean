import TiltDB
import TiltImport
import Zone0300
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0600

private noncomputable def pk2400 : Packet EdenMoment.prices 2400 Bundle0300.v0 :=
  witness% EdenMoment.prices 2400 Zone300.valid0 Bundle0300.v0
private theorem check2400 : test 2400 Bundle0300.v0 (EdenMoment.prices 2400) pk2400.result = true := by decide +kernel
theorem ok2400 : Done EdenMoment.prices 2400 := ⟨Bundle0300.v0,pk2400,check2400⟩

private noncomputable def pk2401 : Packet EdenMoment.prices 2401 Bundle0300.v1 :=
  witness% EdenMoment.prices 2401 Zone300.valid1 Bundle0300.v1
private theorem check2401 : test 2401 Bundle0300.v1 (EdenMoment.prices 2401) pk2401.result = true := by decide +kernel
theorem ok2401 : Done EdenMoment.prices 2401 := ⟨Bundle0300.v1,pk2401,check2401⟩

private noncomputable def pk2402 : Packet EdenMoment.prices 2402 Bundle0300.v2 :=
  witness% EdenMoment.prices 2402 Zone300.valid2 Bundle0300.v2
private theorem check2402 : test 2402 Bundle0300.v2 (EdenMoment.prices 2402) pk2402.result = true := by decide +kernel
theorem ok2402 : Done EdenMoment.prices 2402 := ⟨Bundle0300.v2,pk2402,check2402⟩

private noncomputable def pk2403 : Packet EdenMoment.prices 2403 Bundle0300.v3 :=
  witness% EdenMoment.prices 2403 Zone300.valid3 Bundle0300.v3
private theorem check2403 : test 2403 Bundle0300.v3 (EdenMoment.prices 2403) pk2403.result = true := by decide +kernel
theorem ok2403 : Done EdenMoment.prices 2403 := ⟨Bundle0300.v3,pk2403,check2403⟩
theorem ready : Complete prices 2400 2404 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2400) (EdenMoment.single ok2401)) (EdenMoment.merge (EdenMoment.single ok2402) (EdenMoment.single ok2403)))
end TiltSeg0600
#print axioms TiltSeg0600.ready
