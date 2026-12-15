import TiltDB
import TiltImport
import Zone0118
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0237

private noncomputable def pk948 : Packet EdenMoment.prices 948 Bundle0118.v4 :=
  witness% EdenMoment.prices 948 Zone118.valid4 Bundle0118.v4
private theorem check948 : test 948 Bundle0118.v4 (EdenMoment.prices 948) pk948.result = true := by decide +kernel
theorem ok948 : Done EdenMoment.prices 948 := ⟨Bundle0118.v4,pk948,check948⟩

private noncomputable def pk949 : Packet EdenMoment.prices 949 Bundle0118.v5 :=
  witness% EdenMoment.prices 949 Zone118.valid5 Bundle0118.v5
private theorem check949 : test 949 Bundle0118.v5 (EdenMoment.prices 949) pk949.result = true := by decide +kernel
theorem ok949 : Done EdenMoment.prices 949 := ⟨Bundle0118.v5,pk949,check949⟩

private noncomputable def pk950 : Packet EdenMoment.prices 950 Bundle0118.v6 :=
  witness% EdenMoment.prices 950 Zone118.valid6 Bundle0118.v6
private theorem check950 : test 950 Bundle0118.v6 (EdenMoment.prices 950) pk950.result = true := by decide +kernel
theorem ok950 : Done EdenMoment.prices 950 := ⟨Bundle0118.v6,pk950,check950⟩

private noncomputable def pk951 : Packet EdenMoment.prices 951 Bundle0118.v7 :=
  witness% EdenMoment.prices 951 Zone118.valid7 Bundle0118.v7
private theorem check951 : test 951 Bundle0118.v7 (EdenMoment.prices 951) pk951.result = true := by decide +kernel
theorem ok951 : Done EdenMoment.prices 951 := ⟨Bundle0118.v7,pk951,check951⟩
theorem ready : Complete prices 948 952 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok948) (EdenMoment.single ok949)) (EdenMoment.merge (EdenMoment.single ok950) (EdenMoment.single ok951)))
end TiltSeg0237
#print axioms TiltSeg0237.ready
