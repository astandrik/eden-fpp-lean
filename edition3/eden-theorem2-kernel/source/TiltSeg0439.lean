import TiltDB
import TiltImport
import Zone0219
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0439

private noncomputable def pk1756 : Packet EdenMoment.prices 1756 Bundle0219.v4 :=
  witness% EdenMoment.prices 1756 Zone219.valid4 Bundle0219.v4
private theorem check1756 : test 1756 Bundle0219.v4 (EdenMoment.prices 1756) pk1756.result = true := by decide +kernel
theorem ok1756 : Done EdenMoment.prices 1756 := ⟨Bundle0219.v4,pk1756,check1756⟩

private noncomputable def pk1757 : Packet EdenMoment.prices 1757 Bundle0219.v5 :=
  witness% EdenMoment.prices 1757 Zone219.valid5 Bundle0219.v5
private theorem check1757 : test 1757 Bundle0219.v5 (EdenMoment.prices 1757) pk1757.result = true := by decide +kernel
theorem ok1757 : Done EdenMoment.prices 1757 := ⟨Bundle0219.v5,pk1757,check1757⟩

private noncomputable def pk1758 : Packet EdenMoment.prices 1758 Bundle0219.v6 :=
  witness% EdenMoment.prices 1758 Zone219.valid6 Bundle0219.v6
private theorem check1758 : test 1758 Bundle0219.v6 (EdenMoment.prices 1758) pk1758.result = true := by decide +kernel
theorem ok1758 : Done EdenMoment.prices 1758 := ⟨Bundle0219.v6,pk1758,check1758⟩

private noncomputable def pk1759 : Packet EdenMoment.prices 1759 Bundle0219.v7 :=
  witness% EdenMoment.prices 1759 Zone219.valid7 Bundle0219.v7
private theorem check1759 : test 1759 Bundle0219.v7 (EdenMoment.prices 1759) pk1759.result = true := by decide +kernel
theorem ok1759 : Done EdenMoment.prices 1759 := ⟨Bundle0219.v7,pk1759,check1759⟩
theorem ready : Complete prices 1756 1760 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1756) (EdenMoment.single ok1757)) (EdenMoment.merge (EdenMoment.single ok1758) (EdenMoment.single ok1759)))
end TiltSeg0439
#print axioms TiltSeg0439.ready
