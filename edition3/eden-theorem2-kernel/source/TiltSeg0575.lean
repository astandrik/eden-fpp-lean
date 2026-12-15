import TiltDB
import TiltImport
import Zone0287
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0575

private noncomputable def pk2300 : Packet EdenMoment.prices 2300 Bundle0287.v4 :=
  witness% EdenMoment.prices 2300 Zone287.valid4 Bundle0287.v4
private theorem check2300 : test 2300 Bundle0287.v4 (EdenMoment.prices 2300) pk2300.result = true := by decide +kernel
theorem ok2300 : Done EdenMoment.prices 2300 := ⟨Bundle0287.v4,pk2300,check2300⟩

private noncomputable def pk2301 : Packet EdenMoment.prices 2301 Bundle0287.v5 :=
  witness% EdenMoment.prices 2301 Zone287.valid5 Bundle0287.v5
private theorem check2301 : test 2301 Bundle0287.v5 (EdenMoment.prices 2301) pk2301.result = true := by decide +kernel
theorem ok2301 : Done EdenMoment.prices 2301 := ⟨Bundle0287.v5,pk2301,check2301⟩

private noncomputable def pk2302 : Packet EdenMoment.prices 2302 Bundle0287.v6 :=
  witness% EdenMoment.prices 2302 Zone287.valid6 Bundle0287.v6
private theorem check2302 : test 2302 Bundle0287.v6 (EdenMoment.prices 2302) pk2302.result = true := by decide +kernel
theorem ok2302 : Done EdenMoment.prices 2302 := ⟨Bundle0287.v6,pk2302,check2302⟩

private noncomputable def pk2303 : Packet EdenMoment.prices 2303 Bundle0287.v7 :=
  witness% EdenMoment.prices 2303 Zone287.valid7 Bundle0287.v7
private theorem check2303 : test 2303 Bundle0287.v7 (EdenMoment.prices 2303) pk2303.result = true := by decide +kernel
theorem ok2303 : Done EdenMoment.prices 2303 := ⟨Bundle0287.v7,pk2303,check2303⟩
theorem ready : Complete prices 2300 2304 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2300) (EdenMoment.single ok2301)) (EdenMoment.merge (EdenMoment.single ok2302) (EdenMoment.single ok2303)))
end TiltSeg0575
#print axioms TiltSeg0575.ready
