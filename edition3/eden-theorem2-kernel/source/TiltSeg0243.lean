import TiltDB
import TiltImport
import Zone0121
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0243

private noncomputable def pk972 : Packet EdenMoment.prices 972 Bundle0121.v4 :=
  witness% EdenMoment.prices 972 Zone121.valid4 Bundle0121.v4
private theorem check972 : test 972 Bundle0121.v4 (EdenMoment.prices 972) pk972.result = true := by decide +kernel
theorem ok972 : Done EdenMoment.prices 972 := ⟨Bundle0121.v4,pk972,check972⟩

private noncomputable def pk973 : Packet EdenMoment.prices 973 Bundle0121.v5 :=
  witness% EdenMoment.prices 973 Zone121.valid5 Bundle0121.v5
private theorem check973 : test 973 Bundle0121.v5 (EdenMoment.prices 973) pk973.result = true := by decide +kernel
theorem ok973 : Done EdenMoment.prices 973 := ⟨Bundle0121.v5,pk973,check973⟩

private noncomputable def pk974 : Packet EdenMoment.prices 974 Bundle0121.v6 :=
  witness% EdenMoment.prices 974 Zone121.valid6 Bundle0121.v6
private theorem check974 : test 974 Bundle0121.v6 (EdenMoment.prices 974) pk974.result = true := by decide +kernel
theorem ok974 : Done EdenMoment.prices 974 := ⟨Bundle0121.v6,pk974,check974⟩

private noncomputable def pk975 : Packet EdenMoment.prices 975 Bundle0121.v7 :=
  witness% EdenMoment.prices 975 Zone121.valid7 Bundle0121.v7
private theorem check975 : test 975 Bundle0121.v7 (EdenMoment.prices 975) pk975.result = true := by decide +kernel
theorem ok975 : Done EdenMoment.prices 975 := ⟨Bundle0121.v7,pk975,check975⟩
theorem ready : Complete prices 972 976 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok972) (EdenMoment.single ok973)) (EdenMoment.merge (EdenMoment.single ok974) (EdenMoment.single ok975)))
end TiltSeg0243
#print axioms TiltSeg0243.ready
