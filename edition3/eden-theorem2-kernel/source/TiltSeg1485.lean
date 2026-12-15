import TiltDB
import TiltImport
import Zone0742
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1485

private noncomputable def pk5940 : Packet EdenMoment.prices 5940 Bundle0742.v4 :=
  witness% EdenMoment.prices 5940 Zone742.valid4 Bundle0742.v4
private theorem check5940 : test 5940 Bundle0742.v4 (EdenMoment.prices 5940) pk5940.result = true := by decide +kernel
theorem ok5940 : Done EdenMoment.prices 5940 := ⟨Bundle0742.v4,pk5940,check5940⟩

private noncomputable def pk5941 : Packet EdenMoment.prices 5941 Bundle0742.v5 :=
  witness% EdenMoment.prices 5941 Zone742.valid5 Bundle0742.v5
private theorem check5941 : test 5941 Bundle0742.v5 (EdenMoment.prices 5941) pk5941.result = true := by decide +kernel
theorem ok5941 : Done EdenMoment.prices 5941 := ⟨Bundle0742.v5,pk5941,check5941⟩

private noncomputable def pk5942 : Packet EdenMoment.prices 5942 Bundle0742.v6 :=
  witness% EdenMoment.prices 5942 Zone742.valid6 Bundle0742.v6
private theorem check5942 : test 5942 Bundle0742.v6 (EdenMoment.prices 5942) pk5942.result = true := by decide +kernel
theorem ok5942 : Done EdenMoment.prices 5942 := ⟨Bundle0742.v6,pk5942,check5942⟩

private noncomputable def pk5943 : Packet EdenMoment.prices 5943 Bundle0742.v7 :=
  witness% EdenMoment.prices 5943 Zone742.valid7 Bundle0742.v7
private theorem check5943 : test 5943 Bundle0742.v7 (EdenMoment.prices 5943) pk5943.result = true := by decide +kernel
theorem ok5943 : Done EdenMoment.prices 5943 := ⟨Bundle0742.v7,pk5943,check5943⟩
theorem ready : Complete prices 5940 5944 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5940) (EdenMoment.single ok5941)) (EdenMoment.merge (EdenMoment.single ok5942) (EdenMoment.single ok5943)))
end TiltSeg1485
#print axioms TiltSeg1485.ready
