import TiltDB
import TiltImport
import Zone0748
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1496

private noncomputable def pk5984 : Packet EdenMoment.prices 5984 Bundle0748.v0 :=
  witness% EdenMoment.prices 5984 Zone748.valid0 Bundle0748.v0
private theorem check5984 : test 5984 Bundle0748.v0 (EdenMoment.prices 5984) pk5984.result = true := by decide +kernel
theorem ok5984 : Done EdenMoment.prices 5984 := ⟨Bundle0748.v0,pk5984,check5984⟩

private noncomputable def pk5985 : Packet EdenMoment.prices 5985 Bundle0748.v1 :=
  witness% EdenMoment.prices 5985 Zone748.valid1 Bundle0748.v1
private theorem check5985 : test 5985 Bundle0748.v1 (EdenMoment.prices 5985) pk5985.result = true := by decide +kernel
theorem ok5985 : Done EdenMoment.prices 5985 := ⟨Bundle0748.v1,pk5985,check5985⟩

private noncomputable def pk5986 : Packet EdenMoment.prices 5986 Bundle0748.v2 :=
  witness% EdenMoment.prices 5986 Zone748.valid2 Bundle0748.v2
private theorem check5986 : test 5986 Bundle0748.v2 (EdenMoment.prices 5986) pk5986.result = true := by decide +kernel
theorem ok5986 : Done EdenMoment.prices 5986 := ⟨Bundle0748.v2,pk5986,check5986⟩

private noncomputable def pk5987 : Packet EdenMoment.prices 5987 Bundle0748.v3 :=
  witness% EdenMoment.prices 5987 Zone748.valid3 Bundle0748.v3
private theorem check5987 : test 5987 Bundle0748.v3 (EdenMoment.prices 5987) pk5987.result = true := by decide +kernel
theorem ok5987 : Done EdenMoment.prices 5987 := ⟨Bundle0748.v3,pk5987,check5987⟩
theorem ready : Complete prices 5984 5988 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5984) (EdenMoment.single ok5985)) (EdenMoment.merge (EdenMoment.single ok5986) (EdenMoment.single ok5987)))
end TiltSeg1496
#print axioms TiltSeg1496.ready
