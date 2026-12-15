import TiltDB
import TiltImport
import Zone0508
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1017

private noncomputable def pk4068 : Packet EdenMoment.prices 4068 Bundle0508.v4 :=
  witness% EdenMoment.prices 4068 Zone508.valid4 Bundle0508.v4
private theorem check4068 : test 4068 Bundle0508.v4 (EdenMoment.prices 4068) pk4068.result = true := by decide +kernel
theorem ok4068 : Done EdenMoment.prices 4068 := ⟨Bundle0508.v4,pk4068,check4068⟩

private noncomputable def pk4069 : Packet EdenMoment.prices 4069 Bundle0508.v5 :=
  witness% EdenMoment.prices 4069 Zone508.valid5 Bundle0508.v5
private theorem check4069 : test 4069 Bundle0508.v5 (EdenMoment.prices 4069) pk4069.result = true := by decide +kernel
theorem ok4069 : Done EdenMoment.prices 4069 := ⟨Bundle0508.v5,pk4069,check4069⟩

private noncomputable def pk4070 : Packet EdenMoment.prices 4070 Bundle0508.v6 :=
  witness% EdenMoment.prices 4070 Zone508.valid6 Bundle0508.v6
private theorem check4070 : test 4070 Bundle0508.v6 (EdenMoment.prices 4070) pk4070.result = true := by decide +kernel
theorem ok4070 : Done EdenMoment.prices 4070 := ⟨Bundle0508.v6,pk4070,check4070⟩

private noncomputable def pk4071 : Packet EdenMoment.prices 4071 Bundle0508.v7 :=
  witness% EdenMoment.prices 4071 Zone508.valid7 Bundle0508.v7
private theorem check4071 : test 4071 Bundle0508.v7 (EdenMoment.prices 4071) pk4071.result = true := by decide +kernel
theorem ok4071 : Done EdenMoment.prices 4071 := ⟨Bundle0508.v7,pk4071,check4071⟩
theorem ready : Complete prices 4068 4072 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4068) (EdenMoment.single ok4069)) (EdenMoment.merge (EdenMoment.single ok4070) (EdenMoment.single ok4071)))
end TiltSeg1017
#print axioms TiltSeg1017.ready
