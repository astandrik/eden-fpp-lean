import TiltDB
import TiltImport
import Zone0692
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1384

private noncomputable def pk5536 : Packet EdenMoment.prices 5536 Bundle0692.v0 :=
  witness% EdenMoment.prices 5536 Zone692.valid0 Bundle0692.v0
private theorem check5536 : test 5536 Bundle0692.v0 (EdenMoment.prices 5536) pk5536.result = true := by decide +kernel
theorem ok5536 : Done EdenMoment.prices 5536 := ⟨Bundle0692.v0,pk5536,check5536⟩

private noncomputable def pk5537 : Packet EdenMoment.prices 5537 Bundle0692.v1 :=
  witness% EdenMoment.prices 5537 Zone692.valid1 Bundle0692.v1
private theorem check5537 : test 5537 Bundle0692.v1 (EdenMoment.prices 5537) pk5537.result = true := by decide +kernel
theorem ok5537 : Done EdenMoment.prices 5537 := ⟨Bundle0692.v1,pk5537,check5537⟩

private noncomputable def pk5538 : Packet EdenMoment.prices 5538 Bundle0692.v2 :=
  witness% EdenMoment.prices 5538 Zone692.valid2 Bundle0692.v2
private theorem check5538 : test 5538 Bundle0692.v2 (EdenMoment.prices 5538) pk5538.result = true := by decide +kernel
theorem ok5538 : Done EdenMoment.prices 5538 := ⟨Bundle0692.v2,pk5538,check5538⟩

private noncomputable def pk5539 : Packet EdenMoment.prices 5539 Bundle0692.v3 :=
  witness% EdenMoment.prices 5539 Zone692.valid3 Bundle0692.v3
private theorem check5539 : test 5539 Bundle0692.v3 (EdenMoment.prices 5539) pk5539.result = true := by decide +kernel
theorem ok5539 : Done EdenMoment.prices 5539 := ⟨Bundle0692.v3,pk5539,check5539⟩
theorem ready : Complete prices 5536 5540 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5536) (EdenMoment.single ok5537)) (EdenMoment.merge (EdenMoment.single ok5538) (EdenMoment.single ok5539)))
end TiltSeg1384
#print axioms TiltSeg1384.ready
