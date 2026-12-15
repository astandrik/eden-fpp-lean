import TiltDB
import TiltImport
import Zone0005
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0011

private noncomputable def pk44 : Packet EdenMoment.prices 44 Bundle0005.v4 :=
  witness% EdenMoment.prices 44 Zone5.valid4 Bundle0005.v4
private theorem check44 : test 44 Bundle0005.v4 (EdenMoment.prices 44) pk44.result = true := by decide +kernel
theorem ok44 : Done EdenMoment.prices 44 := ⟨Bundle0005.v4,pk44,check44⟩

private noncomputable def pk45 : Packet EdenMoment.prices 45 Bundle0005.v5 :=
  witness% EdenMoment.prices 45 Zone5.valid5 Bundle0005.v5
private theorem check45 : test 45 Bundle0005.v5 (EdenMoment.prices 45) pk45.result = true := by decide +kernel
theorem ok45 : Done EdenMoment.prices 45 := ⟨Bundle0005.v5,pk45,check45⟩

private noncomputable def pk46 : Packet EdenMoment.prices 46 Bundle0005.v6 :=
  witness% EdenMoment.prices 46 Zone5.valid6 Bundle0005.v6
private theorem check46 : test 46 Bundle0005.v6 (EdenMoment.prices 46) pk46.result = true := by decide +kernel
theorem ok46 : Done EdenMoment.prices 46 := ⟨Bundle0005.v6,pk46,check46⟩

private noncomputable def pk47 : Packet EdenMoment.prices 47 Bundle0005.v7 :=
  witness% EdenMoment.prices 47 Zone5.valid7 Bundle0005.v7
private theorem check47 : test 47 Bundle0005.v7 (EdenMoment.prices 47) pk47.result = true := by decide +kernel
theorem ok47 : Done EdenMoment.prices 47 := ⟨Bundle0005.v7,pk47,check47⟩
theorem ready : Complete prices 44 48 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok44) (EdenMoment.single ok45)) (EdenMoment.merge (EdenMoment.single ok46) (EdenMoment.single ok47)))
end TiltSeg0011
#print axioms TiltSeg0011.ready
