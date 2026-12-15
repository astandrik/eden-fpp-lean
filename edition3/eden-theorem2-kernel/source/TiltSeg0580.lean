import TiltDB
import TiltImport
import Zone0290
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0580

private noncomputable def pk2320 : Packet EdenMoment.prices 2320 Bundle0290.v0 :=
  witness% EdenMoment.prices 2320 Zone290.valid0 Bundle0290.v0
private theorem check2320 : test 2320 Bundle0290.v0 (EdenMoment.prices 2320) pk2320.result = true := by decide +kernel
theorem ok2320 : Done EdenMoment.prices 2320 := ⟨Bundle0290.v0,pk2320,check2320⟩

private noncomputable def pk2321 : Packet EdenMoment.prices 2321 Bundle0290.v1 :=
  witness% EdenMoment.prices 2321 Zone290.valid1 Bundle0290.v1
private theorem check2321 : test 2321 Bundle0290.v1 (EdenMoment.prices 2321) pk2321.result = true := by decide +kernel
theorem ok2321 : Done EdenMoment.prices 2321 := ⟨Bundle0290.v1,pk2321,check2321⟩

private noncomputable def pk2322 : Packet EdenMoment.prices 2322 Bundle0290.v2 :=
  witness% EdenMoment.prices 2322 Zone290.valid2 Bundle0290.v2
private theorem check2322 : test 2322 Bundle0290.v2 (EdenMoment.prices 2322) pk2322.result = true := by decide +kernel
theorem ok2322 : Done EdenMoment.prices 2322 := ⟨Bundle0290.v2,pk2322,check2322⟩

private noncomputable def pk2323 : Packet EdenMoment.prices 2323 Bundle0290.v3 :=
  witness% EdenMoment.prices 2323 Zone290.valid3 Bundle0290.v3
private theorem check2323 : test 2323 Bundle0290.v3 (EdenMoment.prices 2323) pk2323.result = true := by decide +kernel
theorem ok2323 : Done EdenMoment.prices 2323 := ⟨Bundle0290.v3,pk2323,check2323⟩
theorem ready : Complete prices 2320 2324 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2320) (EdenMoment.single ok2321)) (EdenMoment.merge (EdenMoment.single ok2322) (EdenMoment.single ok2323)))
end TiltSeg0580
#print axioms TiltSeg0580.ready
