import TiltDB
import TiltImport
import Zone0528
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1056

private noncomputable def pk4224 : Packet EdenMoment.prices 4224 Bundle0528.v0 :=
  witness% EdenMoment.prices 4224 Zone528.valid0 Bundle0528.v0
private theorem check4224 : test 4224 Bundle0528.v0 (EdenMoment.prices 4224) pk4224.result = true := by decide +kernel
theorem ok4224 : Done EdenMoment.prices 4224 := ⟨Bundle0528.v0,pk4224,check4224⟩

private noncomputable def pk4225 : Packet EdenMoment.prices 4225 Bundle0528.v1 :=
  witness% EdenMoment.prices 4225 Zone528.valid1 Bundle0528.v1
private theorem check4225 : test 4225 Bundle0528.v1 (EdenMoment.prices 4225) pk4225.result = true := by decide +kernel
theorem ok4225 : Done EdenMoment.prices 4225 := ⟨Bundle0528.v1,pk4225,check4225⟩

private noncomputable def pk4226 : Packet EdenMoment.prices 4226 Bundle0528.v2 :=
  witness% EdenMoment.prices 4226 Zone528.valid2 Bundle0528.v2
private theorem check4226 : test 4226 Bundle0528.v2 (EdenMoment.prices 4226) pk4226.result = true := by decide +kernel
theorem ok4226 : Done EdenMoment.prices 4226 := ⟨Bundle0528.v2,pk4226,check4226⟩

private noncomputable def pk4227 : Packet EdenMoment.prices 4227 Bundle0528.v3 :=
  witness% EdenMoment.prices 4227 Zone528.valid3 Bundle0528.v3
private theorem check4227 : test 4227 Bundle0528.v3 (EdenMoment.prices 4227) pk4227.result = true := by decide +kernel
theorem ok4227 : Done EdenMoment.prices 4227 := ⟨Bundle0528.v3,pk4227,check4227⟩
theorem ready : Complete prices 4224 4228 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4224) (EdenMoment.single ok4225)) (EdenMoment.merge (EdenMoment.single ok4226) (EdenMoment.single ok4227)))
end TiltSeg1056
#print axioms TiltSeg1056.ready
