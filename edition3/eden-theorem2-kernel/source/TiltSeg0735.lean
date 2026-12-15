import TiltDB
import TiltImport
import Zone0367
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0735

private noncomputable def pk2940 : Packet EdenMoment.prices 2940 Bundle0367.v4 :=
  witness% EdenMoment.prices 2940 Zone367.valid4 Bundle0367.v4
private theorem check2940 : test 2940 Bundle0367.v4 (EdenMoment.prices 2940) pk2940.result = true := by decide +kernel
theorem ok2940 : Done EdenMoment.prices 2940 := ⟨Bundle0367.v4,pk2940,check2940⟩

private noncomputable def pk2941 : Packet EdenMoment.prices 2941 Bundle0367.v5 :=
  witness% EdenMoment.prices 2941 Zone367.valid5 Bundle0367.v5
private theorem check2941 : test 2941 Bundle0367.v5 (EdenMoment.prices 2941) pk2941.result = true := by decide +kernel
theorem ok2941 : Done EdenMoment.prices 2941 := ⟨Bundle0367.v5,pk2941,check2941⟩

private noncomputable def pk2942 : Packet EdenMoment.prices 2942 Bundle0367.v6 :=
  witness% EdenMoment.prices 2942 Zone367.valid6 Bundle0367.v6
private theorem check2942 : test 2942 Bundle0367.v6 (EdenMoment.prices 2942) pk2942.result = true := by decide +kernel
theorem ok2942 : Done EdenMoment.prices 2942 := ⟨Bundle0367.v6,pk2942,check2942⟩

private noncomputable def pk2943 : Packet EdenMoment.prices 2943 Bundle0367.v7 :=
  witness% EdenMoment.prices 2943 Zone367.valid7 Bundle0367.v7
private theorem check2943 : test 2943 Bundle0367.v7 (EdenMoment.prices 2943) pk2943.result = true := by decide +kernel
theorem ok2943 : Done EdenMoment.prices 2943 := ⟨Bundle0367.v7,pk2943,check2943⟩
theorem ready : Complete prices 2940 2944 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2940) (EdenMoment.single ok2941)) (EdenMoment.merge (EdenMoment.single ok2942) (EdenMoment.single ok2943)))
end TiltSeg0735
#print axioms TiltSeg0735.ready
