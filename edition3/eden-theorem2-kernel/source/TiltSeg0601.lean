import TiltDB
import TiltImport
import Zone0300
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0601

private noncomputable def pk2404 : Packet EdenMoment.prices 2404 Bundle0300.v4 :=
  witness% EdenMoment.prices 2404 Zone300.valid4 Bundle0300.v4
private theorem check2404 : test 2404 Bundle0300.v4 (EdenMoment.prices 2404) pk2404.result = true := by decide +kernel
theorem ok2404 : Done EdenMoment.prices 2404 := ⟨Bundle0300.v4,pk2404,check2404⟩

private noncomputable def pk2405 : Packet EdenMoment.prices 2405 Bundle0300.v5 :=
  witness% EdenMoment.prices 2405 Zone300.valid5 Bundle0300.v5
private theorem check2405 : test 2405 Bundle0300.v5 (EdenMoment.prices 2405) pk2405.result = true := by decide +kernel
theorem ok2405 : Done EdenMoment.prices 2405 := ⟨Bundle0300.v5,pk2405,check2405⟩

private noncomputable def pk2406 : Packet EdenMoment.prices 2406 Bundle0300.v6 :=
  witness% EdenMoment.prices 2406 Zone300.valid6 Bundle0300.v6
private theorem check2406 : test 2406 Bundle0300.v6 (EdenMoment.prices 2406) pk2406.result = true := by decide +kernel
theorem ok2406 : Done EdenMoment.prices 2406 := ⟨Bundle0300.v6,pk2406,check2406⟩

private noncomputable def pk2407 : Packet EdenMoment.prices 2407 Bundle0300.v7 :=
  witness% EdenMoment.prices 2407 Zone300.valid7 Bundle0300.v7
private theorem check2407 : test 2407 Bundle0300.v7 (EdenMoment.prices 2407) pk2407.result = true := by decide +kernel
theorem ok2407 : Done EdenMoment.prices 2407 := ⟨Bundle0300.v7,pk2407,check2407⟩
theorem ready : Complete prices 2404 2408 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2404) (EdenMoment.single ok2405)) (EdenMoment.merge (EdenMoment.single ok2406) (EdenMoment.single ok2407)))
end TiltSeg0601
#print axioms TiltSeg0601.ready
