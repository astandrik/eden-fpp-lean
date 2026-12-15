import TiltDB
import TiltImport
import Zone0491
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0983

private noncomputable def pk3932 : Packet EdenMoment.prices 3932 Bundle0491.v4 :=
  witness% EdenMoment.prices 3932 Zone491.valid4 Bundle0491.v4
private theorem check3932 : test 3932 Bundle0491.v4 (EdenMoment.prices 3932) pk3932.result = true := by decide +kernel
theorem ok3932 : Done EdenMoment.prices 3932 := ⟨Bundle0491.v4,pk3932,check3932⟩

private noncomputable def pk3933 : Packet EdenMoment.prices 3933 Bundle0491.v5 :=
  witness% EdenMoment.prices 3933 Zone491.valid5 Bundle0491.v5
private theorem check3933 : test 3933 Bundle0491.v5 (EdenMoment.prices 3933) pk3933.result = true := by decide +kernel
theorem ok3933 : Done EdenMoment.prices 3933 := ⟨Bundle0491.v5,pk3933,check3933⟩

private noncomputable def pk3934 : Packet EdenMoment.prices 3934 Bundle0491.v6 :=
  witness% EdenMoment.prices 3934 Zone491.valid6 Bundle0491.v6
private theorem check3934 : test 3934 Bundle0491.v6 (EdenMoment.prices 3934) pk3934.result = true := by decide +kernel
theorem ok3934 : Done EdenMoment.prices 3934 := ⟨Bundle0491.v6,pk3934,check3934⟩

private noncomputable def pk3935 : Packet EdenMoment.prices 3935 Bundle0491.v7 :=
  witness% EdenMoment.prices 3935 Zone491.valid7 Bundle0491.v7
private theorem check3935 : test 3935 Bundle0491.v7 (EdenMoment.prices 3935) pk3935.result = true := by decide +kernel
theorem ok3935 : Done EdenMoment.prices 3935 := ⟨Bundle0491.v7,pk3935,check3935⟩
theorem ready : Complete prices 3932 3936 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3932) (EdenMoment.single ok3933)) (EdenMoment.merge (EdenMoment.single ok3934) (EdenMoment.single ok3935)))
end TiltSeg0983
#print axioms TiltSeg0983.ready
