import TiltDB
import TiltImport
import Zone0421
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0843

private noncomputable def pk3372 : Packet EdenMoment.prices 3372 Bundle0421.v4 :=
  witness% EdenMoment.prices 3372 Zone421.valid4 Bundle0421.v4
private theorem check3372 : test 3372 Bundle0421.v4 (EdenMoment.prices 3372) pk3372.result = true := by decide +kernel
theorem ok3372 : Done EdenMoment.prices 3372 := ⟨Bundle0421.v4,pk3372,check3372⟩

private noncomputable def pk3373 : Packet EdenMoment.prices 3373 Bundle0421.v5 :=
  witness% EdenMoment.prices 3373 Zone421.valid5 Bundle0421.v5
private theorem check3373 : test 3373 Bundle0421.v5 (EdenMoment.prices 3373) pk3373.result = true := by decide +kernel
theorem ok3373 : Done EdenMoment.prices 3373 := ⟨Bundle0421.v5,pk3373,check3373⟩

private noncomputable def pk3374 : Packet EdenMoment.prices 3374 Bundle0421.v6 :=
  witness% EdenMoment.prices 3374 Zone421.valid6 Bundle0421.v6
private theorem check3374 : test 3374 Bundle0421.v6 (EdenMoment.prices 3374) pk3374.result = true := by decide +kernel
theorem ok3374 : Done EdenMoment.prices 3374 := ⟨Bundle0421.v6,pk3374,check3374⟩

private noncomputable def pk3375 : Packet EdenMoment.prices 3375 Bundle0421.v7 :=
  witness% EdenMoment.prices 3375 Zone421.valid7 Bundle0421.v7
private theorem check3375 : test 3375 Bundle0421.v7 (EdenMoment.prices 3375) pk3375.result = true := by decide +kernel
theorem ok3375 : Done EdenMoment.prices 3375 := ⟨Bundle0421.v7,pk3375,check3375⟩
theorem ready : Complete prices 3372 3376 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3372) (EdenMoment.single ok3373)) (EdenMoment.merge (EdenMoment.single ok3374) (EdenMoment.single ok3375)))
end TiltSeg0843
#print axioms TiltSeg0843.ready
