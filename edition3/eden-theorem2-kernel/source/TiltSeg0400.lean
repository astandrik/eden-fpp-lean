import TiltDB
import TiltImport
import Zone0200
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0400

private noncomputable def pk1600 : Packet EdenMoment.prices 1600 Bundle0200.v0 :=
  witness% EdenMoment.prices 1600 Zone200.valid0 Bundle0200.v0
private theorem check1600 : test 1600 Bundle0200.v0 (EdenMoment.prices 1600) pk1600.result = true := by decide +kernel
theorem ok1600 : Done EdenMoment.prices 1600 := ⟨Bundle0200.v0,pk1600,check1600⟩

private noncomputable def pk1601 : Packet EdenMoment.prices 1601 Bundle0200.v1 :=
  witness% EdenMoment.prices 1601 Zone200.valid1 Bundle0200.v1
private theorem check1601 : test 1601 Bundle0200.v1 (EdenMoment.prices 1601) pk1601.result = true := by decide +kernel
theorem ok1601 : Done EdenMoment.prices 1601 := ⟨Bundle0200.v1,pk1601,check1601⟩

private noncomputable def pk1602 : Packet EdenMoment.prices 1602 Bundle0200.v2 :=
  witness% EdenMoment.prices 1602 Zone200.valid2 Bundle0200.v2
private theorem check1602 : test 1602 Bundle0200.v2 (EdenMoment.prices 1602) pk1602.result = true := by decide +kernel
theorem ok1602 : Done EdenMoment.prices 1602 := ⟨Bundle0200.v2,pk1602,check1602⟩

private noncomputable def pk1603 : Packet EdenMoment.prices 1603 Bundle0200.v3 :=
  witness% EdenMoment.prices 1603 Zone200.valid3 Bundle0200.v3
private theorem check1603 : test 1603 Bundle0200.v3 (EdenMoment.prices 1603) pk1603.result = true := by decide +kernel
theorem ok1603 : Done EdenMoment.prices 1603 := ⟨Bundle0200.v3,pk1603,check1603⟩
theorem ready : Complete prices 1600 1604 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1600) (EdenMoment.single ok1601)) (EdenMoment.merge (EdenMoment.single ok1602) (EdenMoment.single ok1603)))
end TiltSeg0400
#print axioms TiltSeg0400.ready
