import TiltDB
import TiltImport
import Zone0713
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1427

private noncomputable def pk5708 : Packet EdenMoment.prices 5708 Bundle0713.v4 :=
  witness% EdenMoment.prices 5708 Zone713.valid4 Bundle0713.v4
private theorem check5708 : test 5708 Bundle0713.v4 (EdenMoment.prices 5708) pk5708.result = true := by decide +kernel
theorem ok5708 : Done EdenMoment.prices 5708 := ⟨Bundle0713.v4,pk5708,check5708⟩

private noncomputable def pk5709 : Packet EdenMoment.prices 5709 Bundle0713.v5 :=
  witness% EdenMoment.prices 5709 Zone713.valid5 Bundle0713.v5
private theorem check5709 : test 5709 Bundle0713.v5 (EdenMoment.prices 5709) pk5709.result = true := by decide +kernel
theorem ok5709 : Done EdenMoment.prices 5709 := ⟨Bundle0713.v5,pk5709,check5709⟩

private noncomputable def pk5710 : Packet EdenMoment.prices 5710 Bundle0713.v6 :=
  witness% EdenMoment.prices 5710 Zone713.valid6 Bundle0713.v6
private theorem check5710 : test 5710 Bundle0713.v6 (EdenMoment.prices 5710) pk5710.result = true := by decide +kernel
theorem ok5710 : Done EdenMoment.prices 5710 := ⟨Bundle0713.v6,pk5710,check5710⟩

private noncomputable def pk5711 : Packet EdenMoment.prices 5711 Bundle0713.v7 :=
  witness% EdenMoment.prices 5711 Zone713.valid7 Bundle0713.v7
private theorem check5711 : test 5711 Bundle0713.v7 (EdenMoment.prices 5711) pk5711.result = true := by decide +kernel
theorem ok5711 : Done EdenMoment.prices 5711 := ⟨Bundle0713.v7,pk5711,check5711⟩
theorem ready : Complete prices 5708 5712 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5708) (EdenMoment.single ok5709)) (EdenMoment.merge (EdenMoment.single ok5710) (EdenMoment.single ok5711)))
end TiltSeg1427
#print axioms TiltSeg1427.ready
