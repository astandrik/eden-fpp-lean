import TiltDB
import TiltImport
import Zone0091
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0183

private noncomputable def pk732 : Packet EdenMoment.prices 732 Bundle0091.v4 :=
  witness% EdenMoment.prices 732 Zone91.valid4 Bundle0091.v4
private theorem check732 : test 732 Bundle0091.v4 (EdenMoment.prices 732) pk732.result = true := by decide +kernel
theorem ok732 : Done EdenMoment.prices 732 := ⟨Bundle0091.v4,pk732,check732⟩

private noncomputable def pk733 : Packet EdenMoment.prices 733 Bundle0091.v5 :=
  witness% EdenMoment.prices 733 Zone91.valid5 Bundle0091.v5
private theorem check733 : test 733 Bundle0091.v5 (EdenMoment.prices 733) pk733.result = true := by decide +kernel
theorem ok733 : Done EdenMoment.prices 733 := ⟨Bundle0091.v5,pk733,check733⟩

private noncomputable def pk734 : Packet EdenMoment.prices 734 Bundle0091.v6 :=
  witness% EdenMoment.prices 734 Zone91.valid6 Bundle0091.v6
private theorem check734 : test 734 Bundle0091.v6 (EdenMoment.prices 734) pk734.result = true := by decide +kernel
theorem ok734 : Done EdenMoment.prices 734 := ⟨Bundle0091.v6,pk734,check734⟩

private noncomputable def pk735 : Packet EdenMoment.prices 735 Bundle0091.v7 :=
  witness% EdenMoment.prices 735 Zone91.valid7 Bundle0091.v7
private theorem check735 : test 735 Bundle0091.v7 (EdenMoment.prices 735) pk735.result = true := by decide +kernel
theorem ok735 : Done EdenMoment.prices 735 := ⟨Bundle0091.v7,pk735,check735⟩
theorem ready : Complete prices 732 736 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok732) (EdenMoment.single ok733)) (EdenMoment.merge (EdenMoment.single ok734) (EdenMoment.single ok735)))
end TiltSeg0183
#print axioms TiltSeg0183.ready
