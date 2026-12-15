import TiltDB
import TiltImport
import Zone0071
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0143

private noncomputable def pk572 : Packet EdenMoment.prices 572 Bundle0071.v4 :=
  witness% EdenMoment.prices 572 Zone71.valid4 Bundle0071.v4
private theorem check572 : test 572 Bundle0071.v4 (EdenMoment.prices 572) pk572.result = true := by decide +kernel
theorem ok572 : Done EdenMoment.prices 572 := ⟨Bundle0071.v4,pk572,check572⟩

private noncomputable def pk573 : Packet EdenMoment.prices 573 Bundle0071.v5 :=
  witness% EdenMoment.prices 573 Zone71.valid5 Bundle0071.v5
private theorem check573 : test 573 Bundle0071.v5 (EdenMoment.prices 573) pk573.result = true := by decide +kernel
theorem ok573 : Done EdenMoment.prices 573 := ⟨Bundle0071.v5,pk573,check573⟩

private noncomputable def pk574 : Packet EdenMoment.prices 574 Bundle0071.v6 :=
  witness% EdenMoment.prices 574 Zone71.valid6 Bundle0071.v6
private theorem check574 : test 574 Bundle0071.v6 (EdenMoment.prices 574) pk574.result = true := by decide +kernel
theorem ok574 : Done EdenMoment.prices 574 := ⟨Bundle0071.v6,pk574,check574⟩

private noncomputable def pk575 : Packet EdenMoment.prices 575 Bundle0071.v7 :=
  witness% EdenMoment.prices 575 Zone71.valid7 Bundle0071.v7
private theorem check575 : test 575 Bundle0071.v7 (EdenMoment.prices 575) pk575.result = true := by decide +kernel
theorem ok575 : Done EdenMoment.prices 575 := ⟨Bundle0071.v7,pk575,check575⟩
theorem ready : Complete prices 572 576 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok572) (EdenMoment.single ok573)) (EdenMoment.merge (EdenMoment.single ok574) (EdenMoment.single ok575)))
end TiltSeg0143
#print axioms TiltSeg0143.ready
