import TiltDB
import TiltImport
import Zone0624
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1249

private noncomputable def pk4996 : Packet EdenMoment.prices 4996 Bundle0624.v4 :=
  witness% EdenMoment.prices 4996 Zone624.valid4 Bundle0624.v4
private theorem check4996 : test 4996 Bundle0624.v4 (EdenMoment.prices 4996) pk4996.result = true := by decide +kernel
theorem ok4996 : Done EdenMoment.prices 4996 := ⟨Bundle0624.v4,pk4996,check4996⟩

private noncomputable def pk4997 : Packet EdenMoment.prices 4997 Bundle0624.v5 :=
  witness% EdenMoment.prices 4997 Zone624.valid5 Bundle0624.v5
private theorem check4997 : test 4997 Bundle0624.v5 (EdenMoment.prices 4997) pk4997.result = true := by decide +kernel
theorem ok4997 : Done EdenMoment.prices 4997 := ⟨Bundle0624.v5,pk4997,check4997⟩

private noncomputable def pk4998 : Packet EdenMoment.prices 4998 Bundle0624.v6 :=
  witness% EdenMoment.prices 4998 Zone624.valid6 Bundle0624.v6
private theorem check4998 : test 4998 Bundle0624.v6 (EdenMoment.prices 4998) pk4998.result = true := by decide +kernel
theorem ok4998 : Done EdenMoment.prices 4998 := ⟨Bundle0624.v6,pk4998,check4998⟩

private noncomputable def pk4999 : Packet EdenMoment.prices 4999 Bundle0624.v7 :=
  witness% EdenMoment.prices 4999 Zone624.valid7 Bundle0624.v7
private theorem check4999 : test 4999 Bundle0624.v7 (EdenMoment.prices 4999) pk4999.result = true := by decide +kernel
theorem ok4999 : Done EdenMoment.prices 4999 := ⟨Bundle0624.v7,pk4999,check4999⟩
theorem ready : Complete prices 4996 5000 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4996) (EdenMoment.single ok4997)) (EdenMoment.merge (EdenMoment.single ok4998) (EdenMoment.single ok4999)))
end TiltSeg1249
#print axioms TiltSeg1249.ready
