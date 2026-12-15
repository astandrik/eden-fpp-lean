import TiltDB
import TiltImport
import Zone0196
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0393

private noncomputable def pk1572 : Packet EdenMoment.prices 1572 Bundle0196.v4 :=
  witness% EdenMoment.prices 1572 Zone196.valid4 Bundle0196.v4
private theorem check1572 : test 1572 Bundle0196.v4 (EdenMoment.prices 1572) pk1572.result = true := by decide +kernel
theorem ok1572 : Done EdenMoment.prices 1572 := ⟨Bundle0196.v4,pk1572,check1572⟩

private noncomputable def pk1573 : Packet EdenMoment.prices 1573 Bundle0196.v5 :=
  witness% EdenMoment.prices 1573 Zone196.valid5 Bundle0196.v5
private theorem check1573 : test 1573 Bundle0196.v5 (EdenMoment.prices 1573) pk1573.result = true := by decide +kernel
theorem ok1573 : Done EdenMoment.prices 1573 := ⟨Bundle0196.v5,pk1573,check1573⟩

private noncomputable def pk1574 : Packet EdenMoment.prices 1574 Bundle0196.v6 :=
  witness% EdenMoment.prices 1574 Zone196.valid6 Bundle0196.v6
private theorem check1574 : test 1574 Bundle0196.v6 (EdenMoment.prices 1574) pk1574.result = true := by decide +kernel
theorem ok1574 : Done EdenMoment.prices 1574 := ⟨Bundle0196.v6,pk1574,check1574⟩

private noncomputable def pk1575 : Packet EdenMoment.prices 1575 Bundle0196.v7 :=
  witness% EdenMoment.prices 1575 Zone196.valid7 Bundle0196.v7
private theorem check1575 : test 1575 Bundle0196.v7 (EdenMoment.prices 1575) pk1575.result = true := by decide +kernel
theorem ok1575 : Done EdenMoment.prices 1575 := ⟨Bundle0196.v7,pk1575,check1575⟩
theorem ready : Complete prices 1572 1576 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1572) (EdenMoment.single ok1573)) (EdenMoment.merge (EdenMoment.single ok1574) (EdenMoment.single ok1575)))
end TiltSeg0393
#print axioms TiltSeg0393.ready
