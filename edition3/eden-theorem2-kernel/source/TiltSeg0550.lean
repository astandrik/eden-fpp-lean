import TiltDB
import TiltImport
import Zone0275
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0550

private noncomputable def pk2200 : Packet EdenMoment.prices 2200 Bundle0275.v0 :=
  witness% EdenMoment.prices 2200 Zone275.valid0 Bundle0275.v0
private theorem check2200 : test 2200 Bundle0275.v0 (EdenMoment.prices 2200) pk2200.result = true := by decide +kernel
theorem ok2200 : Done EdenMoment.prices 2200 := ⟨Bundle0275.v0,pk2200,check2200⟩

private noncomputable def pk2201 : Packet EdenMoment.prices 2201 Bundle0275.v1 :=
  witness% EdenMoment.prices 2201 Zone275.valid1 Bundle0275.v1
private theorem check2201 : test 2201 Bundle0275.v1 (EdenMoment.prices 2201) pk2201.result = true := by decide +kernel
theorem ok2201 : Done EdenMoment.prices 2201 := ⟨Bundle0275.v1,pk2201,check2201⟩

private noncomputable def pk2202 : Packet EdenMoment.prices 2202 Bundle0275.v2 :=
  witness% EdenMoment.prices 2202 Zone275.valid2 Bundle0275.v2
private theorem check2202 : test 2202 Bundle0275.v2 (EdenMoment.prices 2202) pk2202.result = true := by decide +kernel
theorem ok2202 : Done EdenMoment.prices 2202 := ⟨Bundle0275.v2,pk2202,check2202⟩

private noncomputable def pk2203 : Packet EdenMoment.prices 2203 Bundle0275.v3 :=
  witness% EdenMoment.prices 2203 Zone275.valid3 Bundle0275.v3
private theorem check2203 : test 2203 Bundle0275.v3 (EdenMoment.prices 2203) pk2203.result = true := by decide +kernel
theorem ok2203 : Done EdenMoment.prices 2203 := ⟨Bundle0275.v3,pk2203,check2203⟩
theorem ready : Complete prices 2200 2204 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2200) (EdenMoment.single ok2201)) (EdenMoment.merge (EdenMoment.single ok2202) (EdenMoment.single ok2203)))
end TiltSeg0550
#print axioms TiltSeg0550.ready
