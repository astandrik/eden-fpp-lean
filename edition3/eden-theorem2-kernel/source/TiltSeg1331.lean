import TiltDB
import TiltImport
import Zone0665
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1331

private noncomputable def pk5324 : Packet EdenMoment.prices 5324 Bundle0665.v4 :=
  witness% EdenMoment.prices 5324 Zone665.valid4 Bundle0665.v4
private theorem check5324 : test 5324 Bundle0665.v4 (EdenMoment.prices 5324) pk5324.result = true := by decide +kernel
theorem ok5324 : Done EdenMoment.prices 5324 := ⟨Bundle0665.v4,pk5324,check5324⟩

private noncomputable def pk5325 : Packet EdenMoment.prices 5325 Bundle0665.v5 :=
  witness% EdenMoment.prices 5325 Zone665.valid5 Bundle0665.v5
private theorem check5325 : test 5325 Bundle0665.v5 (EdenMoment.prices 5325) pk5325.result = true := by decide +kernel
theorem ok5325 : Done EdenMoment.prices 5325 := ⟨Bundle0665.v5,pk5325,check5325⟩

private noncomputable def pk5326 : Packet EdenMoment.prices 5326 Bundle0665.v6 :=
  witness% EdenMoment.prices 5326 Zone665.valid6 Bundle0665.v6
private theorem check5326 : test 5326 Bundle0665.v6 (EdenMoment.prices 5326) pk5326.result = true := by decide +kernel
theorem ok5326 : Done EdenMoment.prices 5326 := ⟨Bundle0665.v6,pk5326,check5326⟩

private noncomputable def pk5327 : Packet EdenMoment.prices 5327 Bundle0665.v7 :=
  witness% EdenMoment.prices 5327 Zone665.valid7 Bundle0665.v7
private theorem check5327 : test 5327 Bundle0665.v7 (EdenMoment.prices 5327) pk5327.result = true := by decide +kernel
theorem ok5327 : Done EdenMoment.prices 5327 := ⟨Bundle0665.v7,pk5327,check5327⟩
theorem ready : Complete prices 5324 5328 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5324) (EdenMoment.single ok5325)) (EdenMoment.merge (EdenMoment.single ok5326) (EdenMoment.single ok5327)))
end TiltSeg1331
#print axioms TiltSeg1331.ready
