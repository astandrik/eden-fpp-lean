import TiltDB
import TiltImport
import Zone0618
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1237

private noncomputable def pk4948 : Packet EdenMoment.prices 4948 Bundle0618.v4 :=
  witness% EdenMoment.prices 4948 Zone618.valid4 Bundle0618.v4
private theorem check4948 : test 4948 Bundle0618.v4 (EdenMoment.prices 4948) pk4948.result = true := by decide +kernel
theorem ok4948 : Done EdenMoment.prices 4948 := ⟨Bundle0618.v4,pk4948,check4948⟩

private noncomputable def pk4949 : Packet EdenMoment.prices 4949 Bundle0618.v5 :=
  witness% EdenMoment.prices 4949 Zone618.valid5 Bundle0618.v5
private theorem check4949 : test 4949 Bundle0618.v5 (EdenMoment.prices 4949) pk4949.result = true := by decide +kernel
theorem ok4949 : Done EdenMoment.prices 4949 := ⟨Bundle0618.v5,pk4949,check4949⟩

private noncomputable def pk4950 : Packet EdenMoment.prices 4950 Bundle0618.v6 :=
  witness% EdenMoment.prices 4950 Zone618.valid6 Bundle0618.v6
private theorem check4950 : test 4950 Bundle0618.v6 (EdenMoment.prices 4950) pk4950.result = true := by decide +kernel
theorem ok4950 : Done EdenMoment.prices 4950 := ⟨Bundle0618.v6,pk4950,check4950⟩

private noncomputable def pk4951 : Packet EdenMoment.prices 4951 Bundle0618.v7 :=
  witness% EdenMoment.prices 4951 Zone618.valid7 Bundle0618.v7
private theorem check4951 : test 4951 Bundle0618.v7 (EdenMoment.prices 4951) pk4951.result = true := by decide +kernel
theorem ok4951 : Done EdenMoment.prices 4951 := ⟨Bundle0618.v7,pk4951,check4951⟩
theorem ready : Complete prices 4948 4952 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4948) (EdenMoment.single ok4949)) (EdenMoment.merge (EdenMoment.single ok4950) (EdenMoment.single ok4951)))
end TiltSeg1237
#print axioms TiltSeg1237.ready
