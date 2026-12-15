import TiltDB
import TiltImport
import Zone0675
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1351

private noncomputable def pk5404 : Packet EdenMoment.prices 5404 Bundle0675.v4 :=
  witness% EdenMoment.prices 5404 Zone675.valid4 Bundle0675.v4
private theorem check5404 : test 5404 Bundle0675.v4 (EdenMoment.prices 5404) pk5404.result = true := by decide +kernel
theorem ok5404 : Done EdenMoment.prices 5404 := ⟨Bundle0675.v4,pk5404,check5404⟩

private noncomputable def pk5405 : Packet EdenMoment.prices 5405 Bundle0675.v5 :=
  witness% EdenMoment.prices 5405 Zone675.valid5 Bundle0675.v5
private theorem check5405 : test 5405 Bundle0675.v5 (EdenMoment.prices 5405) pk5405.result = true := by decide +kernel
theorem ok5405 : Done EdenMoment.prices 5405 := ⟨Bundle0675.v5,pk5405,check5405⟩

private noncomputable def pk5406 : Packet EdenMoment.prices 5406 Bundle0675.v6 :=
  witness% EdenMoment.prices 5406 Zone675.valid6 Bundle0675.v6
private theorem check5406 : test 5406 Bundle0675.v6 (EdenMoment.prices 5406) pk5406.result = true := by decide +kernel
theorem ok5406 : Done EdenMoment.prices 5406 := ⟨Bundle0675.v6,pk5406,check5406⟩

private noncomputable def pk5407 : Packet EdenMoment.prices 5407 Bundle0675.v7 :=
  witness% EdenMoment.prices 5407 Zone675.valid7 Bundle0675.v7
private theorem check5407 : test 5407 Bundle0675.v7 (EdenMoment.prices 5407) pk5407.result = true := by decide +kernel
theorem ok5407 : Done EdenMoment.prices 5407 := ⟨Bundle0675.v7,pk5407,check5407⟩
theorem ready : Complete prices 5404 5408 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5404) (EdenMoment.single ok5405)) (EdenMoment.merge (EdenMoment.single ok5406) (EdenMoment.single ok5407)))
end TiltSeg1351
#print axioms TiltSeg1351.ready
