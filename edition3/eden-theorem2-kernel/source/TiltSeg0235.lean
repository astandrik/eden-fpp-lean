import TiltDB
import TiltImport
import Zone0117
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0235

private noncomputable def pk940 : Packet EdenMoment.prices 940 Bundle0117.v4 :=
  witness% EdenMoment.prices 940 Zone117.valid4 Bundle0117.v4
private theorem check940 : test 940 Bundle0117.v4 (EdenMoment.prices 940) pk940.result = true := by decide +kernel
theorem ok940 : Done EdenMoment.prices 940 := ⟨Bundle0117.v4,pk940,check940⟩

private noncomputable def pk941 : Packet EdenMoment.prices 941 Bundle0117.v5 :=
  witness% EdenMoment.prices 941 Zone117.valid5 Bundle0117.v5
private theorem check941 : test 941 Bundle0117.v5 (EdenMoment.prices 941) pk941.result = true := by decide +kernel
theorem ok941 : Done EdenMoment.prices 941 := ⟨Bundle0117.v5,pk941,check941⟩

private noncomputable def pk942 : Packet EdenMoment.prices 942 Bundle0117.v6 :=
  witness% EdenMoment.prices 942 Zone117.valid6 Bundle0117.v6
private theorem check942 : test 942 Bundle0117.v6 (EdenMoment.prices 942) pk942.result = true := by decide +kernel
theorem ok942 : Done EdenMoment.prices 942 := ⟨Bundle0117.v6,pk942,check942⟩

private noncomputable def pk943 : Packet EdenMoment.prices 943 Bundle0117.v7 :=
  witness% EdenMoment.prices 943 Zone117.valid7 Bundle0117.v7
private theorem check943 : test 943 Bundle0117.v7 (EdenMoment.prices 943) pk943.result = true := by decide +kernel
theorem ok943 : Done EdenMoment.prices 943 := ⟨Bundle0117.v7,pk943,check943⟩
theorem ready : Complete prices 940 944 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok940) (EdenMoment.single ok941)) (EdenMoment.merge (EdenMoment.single ok942) (EdenMoment.single ok943)))
end TiltSeg0235
#print axioms TiltSeg0235.ready
