import TiltDB
import TiltImport
import Zone0062
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0124

private noncomputable def pk496 : Packet EdenMoment.prices 496 Bundle0062.v0 :=
  witness% EdenMoment.prices 496 Zone62.valid0 Bundle0062.v0
private theorem check496 : test 496 Bundle0062.v0 (EdenMoment.prices 496) pk496.result = true := by decide +kernel
theorem ok496 : Done EdenMoment.prices 496 := ⟨Bundle0062.v0,pk496,check496⟩

private noncomputable def pk497 : Packet EdenMoment.prices 497 Bundle0062.v1 :=
  witness% EdenMoment.prices 497 Zone62.valid1 Bundle0062.v1
private theorem check497 : test 497 Bundle0062.v1 (EdenMoment.prices 497) pk497.result = true := by decide +kernel
theorem ok497 : Done EdenMoment.prices 497 := ⟨Bundle0062.v1,pk497,check497⟩

private noncomputable def pk498 : Packet EdenMoment.prices 498 Bundle0062.v2 :=
  witness% EdenMoment.prices 498 Zone62.valid2 Bundle0062.v2
private theorem check498 : test 498 Bundle0062.v2 (EdenMoment.prices 498) pk498.result = true := by decide +kernel
theorem ok498 : Done EdenMoment.prices 498 := ⟨Bundle0062.v2,pk498,check498⟩

private noncomputable def pk499 : Packet EdenMoment.prices 499 Bundle0062.v3 :=
  witness% EdenMoment.prices 499 Zone62.valid3 Bundle0062.v3
private theorem check499 : test 499 Bundle0062.v3 (EdenMoment.prices 499) pk499.result = true := by decide +kernel
theorem ok499 : Done EdenMoment.prices 499 := ⟨Bundle0062.v3,pk499,check499⟩
theorem ready : Complete prices 496 500 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok496) (EdenMoment.single ok497)) (EdenMoment.merge (EdenMoment.single ok498) (EdenMoment.single ok499)))
end TiltSeg0124
#print axioms TiltSeg0124.ready
