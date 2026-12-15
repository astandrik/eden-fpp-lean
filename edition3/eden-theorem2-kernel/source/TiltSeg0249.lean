import TiltDB
import TiltImport
import Zone0124
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0249

private noncomputable def pk996 : Packet EdenMoment.prices 996 Bundle0124.v4 :=
  witness% EdenMoment.prices 996 Zone124.valid4 Bundle0124.v4
private theorem check996 : test 996 Bundle0124.v4 (EdenMoment.prices 996) pk996.result = true := by decide +kernel
theorem ok996 : Done EdenMoment.prices 996 := ⟨Bundle0124.v4,pk996,check996⟩

private noncomputable def pk997 : Packet EdenMoment.prices 997 Bundle0124.v5 :=
  witness% EdenMoment.prices 997 Zone124.valid5 Bundle0124.v5
private theorem check997 : test 997 Bundle0124.v5 (EdenMoment.prices 997) pk997.result = true := by decide +kernel
theorem ok997 : Done EdenMoment.prices 997 := ⟨Bundle0124.v5,pk997,check997⟩

private noncomputable def pk998 : Packet EdenMoment.prices 998 Bundle0124.v6 :=
  witness% EdenMoment.prices 998 Zone124.valid6 Bundle0124.v6
private theorem check998 : test 998 Bundle0124.v6 (EdenMoment.prices 998) pk998.result = true := by decide +kernel
theorem ok998 : Done EdenMoment.prices 998 := ⟨Bundle0124.v6,pk998,check998⟩

private noncomputable def pk999 : Packet EdenMoment.prices 999 Bundle0124.v7 :=
  witness% EdenMoment.prices 999 Zone124.valid7 Bundle0124.v7
private theorem check999 : test 999 Bundle0124.v7 (EdenMoment.prices 999) pk999.result = true := by decide +kernel
theorem ok999 : Done EdenMoment.prices 999 := ⟨Bundle0124.v7,pk999,check999⟩
theorem ready : Complete prices 996 1000 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok996) (EdenMoment.single ok997)) (EdenMoment.merge (EdenMoment.single ok998) (EdenMoment.single ok999)))
end TiltSeg0249
#print axioms TiltSeg0249.ready
