import TiltDB
import TiltImport
import Zone0743
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1487

private noncomputable def pk5948 : Packet EdenMoment.prices 5948 Bundle0743.v4 :=
  witness% EdenMoment.prices 5948 Zone743.valid4 Bundle0743.v4
private theorem check5948 : test 5948 Bundle0743.v4 (EdenMoment.prices 5948) pk5948.result = true := by decide +kernel
theorem ok5948 : Done EdenMoment.prices 5948 := ⟨Bundle0743.v4,pk5948,check5948⟩

private noncomputable def pk5949 : Packet EdenMoment.prices 5949 Bundle0743.v5 :=
  witness% EdenMoment.prices 5949 Zone743.valid5 Bundle0743.v5
private theorem check5949 : test 5949 Bundle0743.v5 (EdenMoment.prices 5949) pk5949.result = true := by decide +kernel
theorem ok5949 : Done EdenMoment.prices 5949 := ⟨Bundle0743.v5,pk5949,check5949⟩

private noncomputable def pk5950 : Packet EdenMoment.prices 5950 Bundle0743.v6 :=
  witness% EdenMoment.prices 5950 Zone743.valid6 Bundle0743.v6
private theorem check5950 : test 5950 Bundle0743.v6 (EdenMoment.prices 5950) pk5950.result = true := by decide +kernel
theorem ok5950 : Done EdenMoment.prices 5950 := ⟨Bundle0743.v6,pk5950,check5950⟩

private noncomputable def pk5951 : Packet EdenMoment.prices 5951 Bundle0743.v7 :=
  witness% EdenMoment.prices 5951 Zone743.valid7 Bundle0743.v7
private theorem check5951 : test 5951 Bundle0743.v7 (EdenMoment.prices 5951) pk5951.result = true := by decide +kernel
theorem ok5951 : Done EdenMoment.prices 5951 := ⟨Bundle0743.v7,pk5951,check5951⟩
theorem ready : Complete prices 5948 5952 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5948) (EdenMoment.single ok5949)) (EdenMoment.merge (EdenMoment.single ok5950) (EdenMoment.single ok5951)))
end TiltSeg1487
#print axioms TiltSeg1487.ready
