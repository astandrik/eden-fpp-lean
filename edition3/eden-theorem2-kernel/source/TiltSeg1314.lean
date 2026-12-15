import TiltDB
import TiltImport
import Zone0657
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1314

private noncomputable def pk5256 : Packet EdenMoment.prices 5256 Bundle0657.v0 :=
  witness% EdenMoment.prices 5256 Zone657.valid0 Bundle0657.v0
private theorem check5256 : test 5256 Bundle0657.v0 (EdenMoment.prices 5256) pk5256.result = true := by decide +kernel
theorem ok5256 : Done EdenMoment.prices 5256 := ⟨Bundle0657.v0,pk5256,check5256⟩

private noncomputable def pk5257 : Packet EdenMoment.prices 5257 Bundle0657.v1 :=
  witness% EdenMoment.prices 5257 Zone657.valid1 Bundle0657.v1
private theorem check5257 : test 5257 Bundle0657.v1 (EdenMoment.prices 5257) pk5257.result = true := by decide +kernel
theorem ok5257 : Done EdenMoment.prices 5257 := ⟨Bundle0657.v1,pk5257,check5257⟩

private noncomputable def pk5258 : Packet EdenMoment.prices 5258 Bundle0657.v2 :=
  witness% EdenMoment.prices 5258 Zone657.valid2 Bundle0657.v2
private theorem check5258 : test 5258 Bundle0657.v2 (EdenMoment.prices 5258) pk5258.result = true := by decide +kernel
theorem ok5258 : Done EdenMoment.prices 5258 := ⟨Bundle0657.v2,pk5258,check5258⟩

private noncomputable def pk5259 : Packet EdenMoment.prices 5259 Bundle0657.v3 :=
  witness% EdenMoment.prices 5259 Zone657.valid3 Bundle0657.v3
private theorem check5259 : test 5259 Bundle0657.v3 (EdenMoment.prices 5259) pk5259.result = true := by decide +kernel
theorem ok5259 : Done EdenMoment.prices 5259 := ⟨Bundle0657.v3,pk5259,check5259⟩
theorem ready : Complete prices 5256 5260 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5256) (EdenMoment.single ok5257)) (EdenMoment.merge (EdenMoment.single ok5258) (EdenMoment.single ok5259)))
end TiltSeg1314
#print axioms TiltSeg1314.ready
