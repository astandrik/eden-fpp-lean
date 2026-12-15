import TiltDB
import TiltImport
import Zone0302
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0605

private noncomputable def pk2420 : Packet EdenMoment.prices 2420 Bundle0302.v4 :=
  witness% EdenMoment.prices 2420 Zone302.valid4 Bundle0302.v4
private theorem check2420 : test 2420 Bundle0302.v4 (EdenMoment.prices 2420) pk2420.result = true := by decide +kernel
theorem ok2420 : Done EdenMoment.prices 2420 := ⟨Bundle0302.v4,pk2420,check2420⟩

private noncomputable def pk2421 : Packet EdenMoment.prices 2421 Bundle0302.v5 :=
  witness% EdenMoment.prices 2421 Zone302.valid5 Bundle0302.v5
private theorem check2421 : test 2421 Bundle0302.v5 (EdenMoment.prices 2421) pk2421.result = true := by decide +kernel
theorem ok2421 : Done EdenMoment.prices 2421 := ⟨Bundle0302.v5,pk2421,check2421⟩

private noncomputable def pk2422 : Packet EdenMoment.prices 2422 Bundle0302.v6 :=
  witness% EdenMoment.prices 2422 Zone302.valid6 Bundle0302.v6
private theorem check2422 : test 2422 Bundle0302.v6 (EdenMoment.prices 2422) pk2422.result = true := by decide +kernel
theorem ok2422 : Done EdenMoment.prices 2422 := ⟨Bundle0302.v6,pk2422,check2422⟩

private noncomputable def pk2423 : Packet EdenMoment.prices 2423 Bundle0302.v7 :=
  witness% EdenMoment.prices 2423 Zone302.valid7 Bundle0302.v7
private theorem check2423 : test 2423 Bundle0302.v7 (EdenMoment.prices 2423) pk2423.result = true := by decide +kernel
theorem ok2423 : Done EdenMoment.prices 2423 := ⟨Bundle0302.v7,pk2423,check2423⟩
theorem ready : Complete prices 2420 2424 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2420) (EdenMoment.single ok2421)) (EdenMoment.merge (EdenMoment.single ok2422) (EdenMoment.single ok2423)))
end TiltSeg0605
#print axioms TiltSeg0605.ready
