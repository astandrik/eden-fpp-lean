import TiltDB
import TiltImport
import Zone0617
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1235

private noncomputable def pk4940 : Packet EdenMoment.prices 4940 Bundle0617.v4 :=
  witness% EdenMoment.prices 4940 Zone617.valid4 Bundle0617.v4
private theorem check4940 : test 4940 Bundle0617.v4 (EdenMoment.prices 4940) pk4940.result = true := by decide +kernel
theorem ok4940 : Done EdenMoment.prices 4940 := ⟨Bundle0617.v4,pk4940,check4940⟩

private noncomputable def pk4941 : Packet EdenMoment.prices 4941 Bundle0617.v5 :=
  witness% EdenMoment.prices 4941 Zone617.valid5 Bundle0617.v5
private theorem check4941 : test 4941 Bundle0617.v5 (EdenMoment.prices 4941) pk4941.result = true := by decide +kernel
theorem ok4941 : Done EdenMoment.prices 4941 := ⟨Bundle0617.v5,pk4941,check4941⟩

private noncomputable def pk4942 : Packet EdenMoment.prices 4942 Bundle0617.v6 :=
  witness% EdenMoment.prices 4942 Zone617.valid6 Bundle0617.v6
private theorem check4942 : test 4942 Bundle0617.v6 (EdenMoment.prices 4942) pk4942.result = true := by decide +kernel
theorem ok4942 : Done EdenMoment.prices 4942 := ⟨Bundle0617.v6,pk4942,check4942⟩

private noncomputable def pk4943 : Packet EdenMoment.prices 4943 Bundle0617.v7 :=
  witness% EdenMoment.prices 4943 Zone617.valid7 Bundle0617.v7
private theorem check4943 : test 4943 Bundle0617.v7 (EdenMoment.prices 4943) pk4943.result = true := by decide +kernel
theorem ok4943 : Done EdenMoment.prices 4943 := ⟨Bundle0617.v7,pk4943,check4943⟩
theorem ready : Complete prices 4940 4944 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4940) (EdenMoment.single ok4941)) (EdenMoment.merge (EdenMoment.single ok4942) (EdenMoment.single ok4943)))
end TiltSeg1235
#print axioms TiltSeg1235.ready
