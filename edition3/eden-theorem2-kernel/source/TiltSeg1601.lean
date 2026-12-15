import TiltDB
import TiltImport
import Zone0800
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1601

private noncomputable def pk6404 : Packet EdenMoment.prices 6404 Bundle0800.v4 :=
  witness% EdenMoment.prices 6404 Zone800.valid4 Bundle0800.v4
private theorem check6404 : test 6404 Bundle0800.v4 (EdenMoment.prices 6404) pk6404.result = true := by decide +kernel
theorem ok6404 : Done EdenMoment.prices 6404 := ⟨Bundle0800.v4,pk6404,check6404⟩

private noncomputable def pk6405 : Packet EdenMoment.prices 6405 Bundle0800.v5 :=
  witness% EdenMoment.prices 6405 Zone800.valid5 Bundle0800.v5
private theorem check6405 : test 6405 Bundle0800.v5 (EdenMoment.prices 6405) pk6405.result = true := by decide +kernel
theorem ok6405 : Done EdenMoment.prices 6405 := ⟨Bundle0800.v5,pk6405,check6405⟩

private noncomputable def pk6406 : Packet EdenMoment.prices 6406 Bundle0800.v6 :=
  witness% EdenMoment.prices 6406 Zone800.valid6 Bundle0800.v6
private theorem check6406 : test 6406 Bundle0800.v6 (EdenMoment.prices 6406) pk6406.result = true := by decide +kernel
theorem ok6406 : Done EdenMoment.prices 6406 := ⟨Bundle0800.v6,pk6406,check6406⟩

private noncomputable def pk6407 : Packet EdenMoment.prices 6407 Bundle0800.v7 :=
  witness% EdenMoment.prices 6407 Zone800.valid7 Bundle0800.v7
private theorem check6407 : test 6407 Bundle0800.v7 (EdenMoment.prices 6407) pk6407.result = true := by decide +kernel
theorem ok6407 : Done EdenMoment.prices 6407 := ⟨Bundle0800.v7,pk6407,check6407⟩
theorem ready : Complete prices 6404 6408 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6404) (EdenMoment.single ok6405)) (EdenMoment.merge (EdenMoment.single ok6406) (EdenMoment.single ok6407)))
end TiltSeg1601
#print axioms TiltSeg1601.ready
