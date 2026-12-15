import TiltDB
import TiltImport
import Zone0621
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1243

private noncomputable def pk4972 : Packet EdenMoment.prices 4972 Bundle0621.v4 :=
  witness% EdenMoment.prices 4972 Zone621.valid4 Bundle0621.v4
private theorem check4972 : test 4972 Bundle0621.v4 (EdenMoment.prices 4972) pk4972.result = true := by decide +kernel
theorem ok4972 : Done EdenMoment.prices 4972 := ⟨Bundle0621.v4,pk4972,check4972⟩

private noncomputable def pk4973 : Packet EdenMoment.prices 4973 Bundle0621.v5 :=
  witness% EdenMoment.prices 4973 Zone621.valid5 Bundle0621.v5
private theorem check4973 : test 4973 Bundle0621.v5 (EdenMoment.prices 4973) pk4973.result = true := by decide +kernel
theorem ok4973 : Done EdenMoment.prices 4973 := ⟨Bundle0621.v5,pk4973,check4973⟩

private noncomputable def pk4974 : Packet EdenMoment.prices 4974 Bundle0621.v6 :=
  witness% EdenMoment.prices 4974 Zone621.valid6 Bundle0621.v6
private theorem check4974 : test 4974 Bundle0621.v6 (EdenMoment.prices 4974) pk4974.result = true := by decide +kernel
theorem ok4974 : Done EdenMoment.prices 4974 := ⟨Bundle0621.v6,pk4974,check4974⟩

private noncomputable def pk4975 : Packet EdenMoment.prices 4975 Bundle0621.v7 :=
  witness% EdenMoment.prices 4975 Zone621.valid7 Bundle0621.v7
private theorem check4975 : test 4975 Bundle0621.v7 (EdenMoment.prices 4975) pk4975.result = true := by decide +kernel
theorem ok4975 : Done EdenMoment.prices 4975 := ⟨Bundle0621.v7,pk4975,check4975⟩
theorem ready : Complete prices 4972 4976 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4972) (EdenMoment.single ok4973)) (EdenMoment.merge (EdenMoment.single ok4974) (EdenMoment.single ok4975)))
end TiltSeg1243
#print axioms TiltSeg1243.ready
