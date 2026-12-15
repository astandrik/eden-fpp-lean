import TiltDB
import TiltImport
import Zone0246
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0493

private noncomputable def pk1972 : Packet EdenMoment.prices 1972 Bundle0246.v4 :=
  witness% EdenMoment.prices 1972 Zone246.valid4 Bundle0246.v4
private theorem check1972 : test 1972 Bundle0246.v4 (EdenMoment.prices 1972) pk1972.result = true := by decide +kernel
theorem ok1972 : Done EdenMoment.prices 1972 := ⟨Bundle0246.v4,pk1972,check1972⟩

private noncomputable def pk1973 : Packet EdenMoment.prices 1973 Bundle0246.v5 :=
  witness% EdenMoment.prices 1973 Zone246.valid5 Bundle0246.v5
private theorem check1973 : test 1973 Bundle0246.v5 (EdenMoment.prices 1973) pk1973.result = true := by decide +kernel
theorem ok1973 : Done EdenMoment.prices 1973 := ⟨Bundle0246.v5,pk1973,check1973⟩

private noncomputable def pk1974 : Packet EdenMoment.prices 1974 Bundle0246.v6 :=
  witness% EdenMoment.prices 1974 Zone246.valid6 Bundle0246.v6
private theorem check1974 : test 1974 Bundle0246.v6 (EdenMoment.prices 1974) pk1974.result = true := by decide +kernel
theorem ok1974 : Done EdenMoment.prices 1974 := ⟨Bundle0246.v6,pk1974,check1974⟩

private noncomputable def pk1975 : Packet EdenMoment.prices 1975 Bundle0246.v7 :=
  witness% EdenMoment.prices 1975 Zone246.valid7 Bundle0246.v7
private theorem check1975 : test 1975 Bundle0246.v7 (EdenMoment.prices 1975) pk1975.result = true := by decide +kernel
theorem ok1975 : Done EdenMoment.prices 1975 := ⟨Bundle0246.v7,pk1975,check1975⟩
theorem ready : Complete prices 1972 1976 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1972) (EdenMoment.single ok1973)) (EdenMoment.merge (EdenMoment.single ok1974) (EdenMoment.single ok1975)))
end TiltSeg0493
#print axioms TiltSeg0493.ready
