import TiltDB
import TiltImport
import Zone0802
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1604

private noncomputable def pk6416 : Packet EdenMoment.prices 6416 Bundle0802.v0 :=
  witness% EdenMoment.prices 6416 Zone802.valid0 Bundle0802.v0
private theorem check6416 : test 6416 Bundle0802.v0 (EdenMoment.prices 6416) pk6416.result = true := by decide +kernel
theorem ok6416 : Done EdenMoment.prices 6416 := ⟨Bundle0802.v0,pk6416,check6416⟩

private noncomputable def pk6417 : Packet EdenMoment.prices 6417 Bundle0802.v1 :=
  witness% EdenMoment.prices 6417 Zone802.valid1 Bundle0802.v1
private theorem check6417 : test 6417 Bundle0802.v1 (EdenMoment.prices 6417) pk6417.result = true := by decide +kernel
theorem ok6417 : Done EdenMoment.prices 6417 := ⟨Bundle0802.v1,pk6417,check6417⟩

private noncomputable def pk6418 : Packet EdenMoment.prices 6418 Bundle0802.v2 :=
  witness% EdenMoment.prices 6418 Zone802.valid2 Bundle0802.v2
private theorem check6418 : test 6418 Bundle0802.v2 (EdenMoment.prices 6418) pk6418.result = true := by decide +kernel
theorem ok6418 : Done EdenMoment.prices 6418 := ⟨Bundle0802.v2,pk6418,check6418⟩

private noncomputable def pk6419 : Packet EdenMoment.prices 6419 Bundle0802.v3 :=
  witness% EdenMoment.prices 6419 Zone802.valid3 Bundle0802.v3
private theorem check6419 : test 6419 Bundle0802.v3 (EdenMoment.prices 6419) pk6419.result = true := by decide +kernel
theorem ok6419 : Done EdenMoment.prices 6419 := ⟨Bundle0802.v3,pk6419,check6419⟩
theorem ready : Complete prices 6416 6420 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6416) (EdenMoment.single ok6417)) (EdenMoment.merge (EdenMoment.single ok6418) (EdenMoment.single ok6419)))
end TiltSeg1604
#print axioms TiltSeg1604.ready
