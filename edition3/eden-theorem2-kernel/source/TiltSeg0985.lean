import TiltDB
import TiltImport
import Zone0492
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0985

private noncomputable def pk3940 : Packet EdenMoment.prices 3940 Bundle0492.v4 :=
  witness% EdenMoment.prices 3940 Zone492.valid4 Bundle0492.v4
private theorem check3940 : test 3940 Bundle0492.v4 (EdenMoment.prices 3940) pk3940.result = true := by decide +kernel
theorem ok3940 : Done EdenMoment.prices 3940 := ⟨Bundle0492.v4,pk3940,check3940⟩

private noncomputable def pk3941 : Packet EdenMoment.prices 3941 Bundle0492.v5 :=
  witness% EdenMoment.prices 3941 Zone492.valid5 Bundle0492.v5
private theorem check3941 : test 3941 Bundle0492.v5 (EdenMoment.prices 3941) pk3941.result = true := by decide +kernel
theorem ok3941 : Done EdenMoment.prices 3941 := ⟨Bundle0492.v5,pk3941,check3941⟩

private noncomputable def pk3942 : Packet EdenMoment.prices 3942 Bundle0492.v6 :=
  witness% EdenMoment.prices 3942 Zone492.valid6 Bundle0492.v6
private theorem check3942 : test 3942 Bundle0492.v6 (EdenMoment.prices 3942) pk3942.result = true := by decide +kernel
theorem ok3942 : Done EdenMoment.prices 3942 := ⟨Bundle0492.v6,pk3942,check3942⟩

private noncomputable def pk3943 : Packet EdenMoment.prices 3943 Bundle0492.v7 :=
  witness% EdenMoment.prices 3943 Zone492.valid7 Bundle0492.v7
private theorem check3943 : test 3943 Bundle0492.v7 (EdenMoment.prices 3943) pk3943.result = true := by decide +kernel
theorem ok3943 : Done EdenMoment.prices 3943 := ⟨Bundle0492.v7,pk3943,check3943⟩
theorem ready : Complete prices 3940 3944 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3940) (EdenMoment.single ok3941)) (EdenMoment.merge (EdenMoment.single ok3942) (EdenMoment.single ok3943)))
end TiltSeg0985
#print axioms TiltSeg0985.ready
