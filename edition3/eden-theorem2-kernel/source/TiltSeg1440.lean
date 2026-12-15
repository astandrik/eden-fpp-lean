import TiltDB
import TiltImport
import Zone0720
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1440

private noncomputable def pk5760 : Packet EdenMoment.prices 5760 Bundle0720.v0 :=
  witness% EdenMoment.prices 5760 Zone720.valid0 Bundle0720.v0
private theorem check5760 : test 5760 Bundle0720.v0 (EdenMoment.prices 5760) pk5760.result = true := by decide +kernel
theorem ok5760 : Done EdenMoment.prices 5760 := ⟨Bundle0720.v0,pk5760,check5760⟩

private noncomputable def pk5761 : Packet EdenMoment.prices 5761 Bundle0720.v1 :=
  witness% EdenMoment.prices 5761 Zone720.valid1 Bundle0720.v1
private theorem check5761 : test 5761 Bundle0720.v1 (EdenMoment.prices 5761) pk5761.result = true := by decide +kernel
theorem ok5761 : Done EdenMoment.prices 5761 := ⟨Bundle0720.v1,pk5761,check5761⟩

private noncomputable def pk5762 : Packet EdenMoment.prices 5762 Bundle0720.v2 :=
  witness% EdenMoment.prices 5762 Zone720.valid2 Bundle0720.v2
private theorem check5762 : test 5762 Bundle0720.v2 (EdenMoment.prices 5762) pk5762.result = true := by decide +kernel
theorem ok5762 : Done EdenMoment.prices 5762 := ⟨Bundle0720.v2,pk5762,check5762⟩

private noncomputable def pk5763 : Packet EdenMoment.prices 5763 Bundle0720.v3 :=
  witness% EdenMoment.prices 5763 Zone720.valid3 Bundle0720.v3
private theorem check5763 : test 5763 Bundle0720.v3 (EdenMoment.prices 5763) pk5763.result = true := by decide +kernel
theorem ok5763 : Done EdenMoment.prices 5763 := ⟨Bundle0720.v3,pk5763,check5763⟩
theorem ready : Complete prices 5760 5764 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5760) (EdenMoment.single ok5761)) (EdenMoment.merge (EdenMoment.single ok5762) (EdenMoment.single ok5763)))
end TiltSeg1440
#print axioms TiltSeg1440.ready
