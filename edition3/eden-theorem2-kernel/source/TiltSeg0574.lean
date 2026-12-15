import TiltDB
import TiltImport
import Zone0287
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0574

private noncomputable def pk2296 : Packet EdenMoment.prices 2296 Bundle0287.v0 :=
  witness% EdenMoment.prices 2296 Zone287.valid0 Bundle0287.v0
private theorem check2296 : test 2296 Bundle0287.v0 (EdenMoment.prices 2296) pk2296.result = true := by decide +kernel
theorem ok2296 : Done EdenMoment.prices 2296 := ⟨Bundle0287.v0,pk2296,check2296⟩

private noncomputable def pk2297 : Packet EdenMoment.prices 2297 Bundle0287.v1 :=
  witness% EdenMoment.prices 2297 Zone287.valid1 Bundle0287.v1
private theorem check2297 : test 2297 Bundle0287.v1 (EdenMoment.prices 2297) pk2297.result = true := by decide +kernel
theorem ok2297 : Done EdenMoment.prices 2297 := ⟨Bundle0287.v1,pk2297,check2297⟩

private noncomputable def pk2298 : Packet EdenMoment.prices 2298 Bundle0287.v2 :=
  witness% EdenMoment.prices 2298 Zone287.valid2 Bundle0287.v2
private theorem check2298 : test 2298 Bundle0287.v2 (EdenMoment.prices 2298) pk2298.result = true := by decide +kernel
theorem ok2298 : Done EdenMoment.prices 2298 := ⟨Bundle0287.v2,pk2298,check2298⟩

private noncomputable def pk2299 : Packet EdenMoment.prices 2299 Bundle0287.v3 :=
  witness% EdenMoment.prices 2299 Zone287.valid3 Bundle0287.v3
private theorem check2299 : test 2299 Bundle0287.v3 (EdenMoment.prices 2299) pk2299.result = true := by decide +kernel
theorem ok2299 : Done EdenMoment.prices 2299 := ⟨Bundle0287.v3,pk2299,check2299⟩
theorem ready : Complete prices 2296 2300 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2296) (EdenMoment.single ok2297)) (EdenMoment.merge (EdenMoment.single ok2298) (EdenMoment.single ok2299)))
end TiltSeg0574
#print axioms TiltSeg0574.ready
