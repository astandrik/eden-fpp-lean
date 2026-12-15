import TiltDB
import TiltImport
import Zone0764
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1529

private noncomputable def pk6116 : Packet EdenMoment.prices 6116 Bundle0764.v4 :=
  witness% EdenMoment.prices 6116 Zone764.valid4 Bundle0764.v4
private theorem check6116 : test 6116 Bundle0764.v4 (EdenMoment.prices 6116) pk6116.result = true := by decide +kernel
theorem ok6116 : Done EdenMoment.prices 6116 := ⟨Bundle0764.v4,pk6116,check6116⟩

private noncomputable def pk6117 : Packet EdenMoment.prices 6117 Bundle0764.v5 :=
  witness% EdenMoment.prices 6117 Zone764.valid5 Bundle0764.v5
private theorem check6117 : test 6117 Bundle0764.v5 (EdenMoment.prices 6117) pk6117.result = true := by decide +kernel
theorem ok6117 : Done EdenMoment.prices 6117 := ⟨Bundle0764.v5,pk6117,check6117⟩

private noncomputable def pk6118 : Packet EdenMoment.prices 6118 Bundle0764.v6 :=
  witness% EdenMoment.prices 6118 Zone764.valid6 Bundle0764.v6
private theorem check6118 : test 6118 Bundle0764.v6 (EdenMoment.prices 6118) pk6118.result = true := by decide +kernel
theorem ok6118 : Done EdenMoment.prices 6118 := ⟨Bundle0764.v6,pk6118,check6118⟩

private noncomputable def pk6119 : Packet EdenMoment.prices 6119 Bundle0764.v7 :=
  witness% EdenMoment.prices 6119 Zone764.valid7 Bundle0764.v7
private theorem check6119 : test 6119 Bundle0764.v7 (EdenMoment.prices 6119) pk6119.result = true := by decide +kernel
theorem ok6119 : Done EdenMoment.prices 6119 := ⟨Bundle0764.v7,pk6119,check6119⟩
theorem ready : Complete prices 6116 6120 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6116) (EdenMoment.single ok6117)) (EdenMoment.merge (EdenMoment.single ok6118) (EdenMoment.single ok6119)))
end TiltSeg1529
#print axioms TiltSeg1529.ready
