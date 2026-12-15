import TiltDB
import TiltImport
import Zone0028
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0056

private noncomputable def pk224 : Packet EdenMoment.prices 224 Bundle0028.v0 :=
  witness% EdenMoment.prices 224 Zone28.valid0 Bundle0028.v0
private theorem check224 : test 224 Bundle0028.v0 (EdenMoment.prices 224) pk224.result = true := by decide +kernel
theorem ok224 : Done EdenMoment.prices 224 := ⟨Bundle0028.v0,pk224,check224⟩

private noncomputable def pk225 : Packet EdenMoment.prices 225 Bundle0028.v1 :=
  witness% EdenMoment.prices 225 Zone28.valid1 Bundle0028.v1
private theorem check225 : test 225 Bundle0028.v1 (EdenMoment.prices 225) pk225.result = true := by decide +kernel
theorem ok225 : Done EdenMoment.prices 225 := ⟨Bundle0028.v1,pk225,check225⟩

private noncomputable def pk226 : Packet EdenMoment.prices 226 Bundle0028.v2 :=
  witness% EdenMoment.prices 226 Zone28.valid2 Bundle0028.v2
private theorem check226 : test 226 Bundle0028.v2 (EdenMoment.prices 226) pk226.result = true := by decide +kernel
theorem ok226 : Done EdenMoment.prices 226 := ⟨Bundle0028.v2,pk226,check226⟩

private noncomputable def pk227 : Packet EdenMoment.prices 227 Bundle0028.v3 :=
  witness% EdenMoment.prices 227 Zone28.valid3 Bundle0028.v3
private theorem check227 : test 227 Bundle0028.v3 (EdenMoment.prices 227) pk227.result = true := by decide +kernel
theorem ok227 : Done EdenMoment.prices 227 := ⟨Bundle0028.v3,pk227,check227⟩
theorem ready : Complete prices 224 228 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok224) (EdenMoment.single ok225)) (EdenMoment.merge (EdenMoment.single ok226) (EdenMoment.single ok227)))
end TiltSeg0056
#print axioms TiltSeg0056.ready
