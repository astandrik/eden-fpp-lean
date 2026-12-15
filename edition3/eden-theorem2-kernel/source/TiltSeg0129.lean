import TiltDB
import TiltImport
import Zone0064
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0129

private noncomputable def pk516 : Packet EdenMoment.prices 516 Bundle0064.v4 :=
  witness% EdenMoment.prices 516 Zone64.valid4 Bundle0064.v4
private theorem check516 : test 516 Bundle0064.v4 (EdenMoment.prices 516) pk516.result = true := by decide +kernel
theorem ok516 : Done EdenMoment.prices 516 := ⟨Bundle0064.v4,pk516,check516⟩

private noncomputable def pk517 : Packet EdenMoment.prices 517 Bundle0064.v5 :=
  witness% EdenMoment.prices 517 Zone64.valid5 Bundle0064.v5
private theorem check517 : test 517 Bundle0064.v5 (EdenMoment.prices 517) pk517.result = true := by decide +kernel
theorem ok517 : Done EdenMoment.prices 517 := ⟨Bundle0064.v5,pk517,check517⟩

private noncomputable def pk518 : Packet EdenMoment.prices 518 Bundle0064.v6 :=
  witness% EdenMoment.prices 518 Zone64.valid6 Bundle0064.v6
private theorem check518 : test 518 Bundle0064.v6 (EdenMoment.prices 518) pk518.result = true := by decide +kernel
theorem ok518 : Done EdenMoment.prices 518 := ⟨Bundle0064.v6,pk518,check518⟩

private noncomputable def pk519 : Packet EdenMoment.prices 519 Bundle0064.v7 :=
  witness% EdenMoment.prices 519 Zone64.valid7 Bundle0064.v7
private theorem check519 : test 519 Bundle0064.v7 (EdenMoment.prices 519) pk519.result = true := by decide +kernel
theorem ok519 : Done EdenMoment.prices 519 := ⟨Bundle0064.v7,pk519,check519⟩
theorem ready : Complete prices 516 520 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok516) (EdenMoment.single ok517)) (EdenMoment.merge (EdenMoment.single ok518) (EdenMoment.single ok519)))
end TiltSeg0129
#print axioms TiltSeg0129.ready
