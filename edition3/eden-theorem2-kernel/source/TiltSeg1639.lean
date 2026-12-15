import TiltDB
import TiltImport
import Zone0819
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1639

private noncomputable def pk6556 : Packet EdenMoment.prices 6556 Bundle0819.v4 :=
  witness% EdenMoment.prices 6556 Zone819.valid4 Bundle0819.v4
private theorem check6556 : test 6556 Bundle0819.v4 (EdenMoment.prices 6556) pk6556.result = true := by decide +kernel
theorem ok6556 : Done EdenMoment.prices 6556 := ⟨Bundle0819.v4,pk6556,check6556⟩

private noncomputable def pk6557 : Packet EdenMoment.prices 6557 Bundle0819.v5 :=
  witness% EdenMoment.prices 6557 Zone819.valid5 Bundle0819.v5
private theorem check6557 : test 6557 Bundle0819.v5 (EdenMoment.prices 6557) pk6557.result = true := by decide +kernel
theorem ok6557 : Done EdenMoment.prices 6557 := ⟨Bundle0819.v5,pk6557,check6557⟩

private noncomputable def pk6558 : Packet EdenMoment.prices 6558 Bundle0819.v6 :=
  witness% EdenMoment.prices 6558 Zone819.valid6 Bundle0819.v6
private theorem check6558 : test 6558 Bundle0819.v6 (EdenMoment.prices 6558) pk6558.result = true := by decide +kernel
theorem ok6558 : Done EdenMoment.prices 6558 := ⟨Bundle0819.v6,pk6558,check6558⟩

private noncomputable def pk6559 : Packet EdenMoment.prices 6559 Bundle0819.v7 :=
  witness% EdenMoment.prices 6559 Zone819.valid7 Bundle0819.v7
private theorem check6559 : test 6559 Bundle0819.v7 (EdenMoment.prices 6559) pk6559.result = true := by decide +kernel
theorem ok6559 : Done EdenMoment.prices 6559 := ⟨Bundle0819.v7,pk6559,check6559⟩
theorem ready : Complete prices 6556 6560 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6556) (EdenMoment.single ok6557)) (EdenMoment.merge (EdenMoment.single ok6558) (EdenMoment.single ok6559)))
end TiltSeg1639
#print axioms TiltSeg1639.ready
